From: "ibizaman" <ibizaman@tiserbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/mitmdump: add logger addon
Date: Mon, 04 Aug 2025 12:46:46 +0000
Message-ID: <430912.patch.9688d1fd1d71@nixpkgs.nixlore.dev>
In-Reply-To: <430912@nixpkgs.nixlore.dev>
References: <430912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430912/commits/9688d1fd1d71ffad3dde66100e5d71a84f389e3b
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/mitmdump.nix  |  4 ++
 .../networking/mitmdump/addons/logger.py      | 48 +++++++++++++++++++
 2 files changed, 52 insertions(+)
 create mode 100644 nixos/modules/services/networking/mitmdump/addons/logger.py

diff --git a/nixos/modules/services/networking/mitmdump.nix b/nixos/modules/services/networking/mitmdump.nix
index 87bbb9432d4d..1931ebf9dc53 100644
--- a/nixos/modules/services/networking/mitmdump.nix
+++ b/nixos/modules/services/networking/mitmdump.nix
@@ -169,6 +169,10 @@ in
         wantedBy = [ "multi-user.target" ];
       }
     ) cfg.instances;
+
+    services.mitmdump.addons = {
+      logger = ./mitmdump/addons/logger.py;
+    };
   };
 
   meta.maintainers = lib.maintainers.ibizaman;
diff --git a/nixos/modules/services/networking/mitmdump/addons/logger.py b/nixos/modules/services/networking/mitmdump/addons/logger.py
new file mode 100644
index 000000000000..a779fc744b95
--- /dev/null
+++ b/nixos/modules/services/networking/mitmdump/addons/logger.py
@@ -0,0 +1,48 @@
+import logging
+from collections.abc import Sequence
+from mitmproxy import ctx, http
+import re
+
+
+logger = logging.getLogger(__name__)
+
+
+class RegexLogger:
+    def __init__(self):
+        self.verbose_patterns = None
+
+    def load(self, loader):
+        loader.add_option(
+            name="verbose_pattern",
+            typespec=Sequence[str],
+            default=[],
+            help="Regex patterns for verbose logging",
+        )
+
+    def response(self, flow: http.HTTPFlow):
+        if self.verbose_patterns is None:
+            self.verbose_patterns = [re.compile(p) for p in ctx.options.verbose_pattern]
+
+        matched = any(p.search(flow.request.path) for p in self.verbose_patterns)
+        if matched:
+            logger.info(format_flow(flow))
+
+
+def format_flow(flow: http.HTTPFlow) -> str:
+    return (
+        "\n"
+        "RequestHeaders:\n"
+        f"    {format_headers(flow.request.headers.items())}\n"
+        f"RequestBody:     {flow.request.get_text()}\n"
+        f"Status:          {flow.response.data.status_code}\n"
+        "ResponseHeaders:\n"
+        f"    {format_headers(flow.response.headers.items())}\n"
+        f"ResponseBody:    {flow.response.get_text()}\n"
+    )
+
+
+def format_headers(headers) -> str:
+    return "\n    ".join(k + ": " + v for k, v in headers)
+
+
+addons = [RegexLogger()]
