From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.vllm: fix not propagating environ in model reg
Date: Fri, 09 Oct 2026 20:55:27 +0000
Message-ID: <572239.patch.6238195bacb8@nixpkgs.nixlore.dev>
In-Reply-To: <572239@nixpkgs.nixlore.dev>
References: <572239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572239/commits/6238195bacb81280f906fd40e63896b778896cb7
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch adds PYTHONPATH, but that also meant the entire existing
environment was removed unlike before. This means some things like
TRITON_CACHE_DIR do not get passed and respected. Fix.
---
 .../python-modules/vllm/0003-propagate-pythonpath.patch         | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/vllm/0003-propagate-pythonpath.patch b/pkgs/development/python-modules/vllm/0003-propagate-pythonpath.patch
index b7ca770d45d6..afafe28c0287 100644
--- a/pkgs/development/python-modules/vllm/0003-propagate-pythonpath.patch
+++ b/pkgs/development/python-modules/vllm/0003-propagate-pythonpath.patch
@@ -7,7 +7,7 @@ index a2de597c8..4c2410209 100644
          # contains relative imports
          returned = subprocess.run(
 -            _SUBPROCESS_COMMAND, input=input_bytes, capture_output=True
-+            _SUBPROCESS_COMMAND, input=input_bytes, capture_output=True, env={'PYTHONPATH': ':'.join(sys.path)},
++            _SUBPROCESS_COMMAND, input=input_bytes, capture_output=True, env={**os.environ, 'PYTHONPATH': ':'.join(sys.path)},
          )
  
          # check if the subprocess is successful
