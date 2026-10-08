From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] buildHomeAssistantComponent: fix hook for structuredAttrs
Date: Thu, 08 Oct 2026 18:10:07 +0000
Message-ID: <571813.patch.7658884e8ece@nixpkgs.nixlore.dev>
In-Reply-To: <571813@nixpkgs.nixlore.dev>
References: <571813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571813/commits/7658884e8ecef4f75c5f74f04d6fbc7f12f4241e
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/build-custom-component/check_manifest.py  | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/build-custom-component/check_manifest.py b/pkgs/servers/home-assistant/build-custom-component/check_manifest.py
index 7091f49800af..8ab6b70430cf 100644
--- a/pkgs/servers/home-assistant/build-custom-component/check_manifest.py
+++ b/pkgs/servers/home-assistant/build-custom-component/check_manifest.py
@@ -16,7 +16,10 @@ def error(msg: str, ret: bool = False) -> bool:
 
 
 def check_derivation_name(manifest: Dict) -> bool:
-    derivation_domain = os.environ.get("domain")
+    with open(os.environ["NIX_ATTRS_JSON_FILE"]) as attrs_fd:
+        attrs = json.load(attrs_fd)
+
+    derivation_domain = attrs.get("domain")
     manifest_domain = manifest["domain"]
     if derivation_domain != manifest_domain:
         return error(
