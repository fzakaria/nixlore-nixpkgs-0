From: "gitmpr" <89863774+gitmpr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] neovim-remote: add patch to use importlib.metadata
Date: Wed, 24 Jun 2026 20:56:27 +0000
Message-ID: <535073.patch.d7666725fbe7@nixpkgs.nixlore.dev>
In-Reply-To: <535073@nixpkgs.nixlore.dev>
References: <535073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535073/commits/d7666725fbe73e30c573087c112e6c987f5341f6
X-GitHub-Login: gitmpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../use-importlib-metadata.patch              | 20 +++++++++++++++++++
 1 file changed, 20 insertions(+)
 create mode 100644 pkgs/by-name/ne/neovim-remote/use-importlib-metadata.patch

diff --git a/pkgs/by-name/ne/neovim-remote/use-importlib-metadata.patch b/pkgs/by-name/ne/neovim-remote/use-importlib-metadata.patch
new file mode 100644
index 000000000000..dd197b1e8d34
--- /dev/null
+++ b/pkgs/by-name/ne/neovim-remote/use-importlib-metadata.patch
@@ -0,0 +1,20 @@
+Use importlib.metadata instead of pkg_resources for version queries.
+
+pkg_resources is a legacy setuptools API. importlib.metadata (stdlib since
+Python 3.8) is the correct replacement and requires no extra runtime dependency.
+
+--- a/nvr/nvr.py
++++ b/nvr/nvr.py
+@@ -360,10 +360,10 @@
+
+
+ def print_versions():
+-    import pkg_resources
+-    print('nvr ' + pkg_resources.require("neovim-remote")[0].version)
+-    print('pynvim ' + pkg_resources.require('pynvim')[0].version)
+-    print('psutil ' + pkg_resources.require('psutil')[0].version)
++    from importlib.metadata import version
++    print('nvr ' + version("neovim-remote"))
++    print('pynvim ' + version('pynvim'))
++    print('psutil ' + version('psutil'))
+     print('Python ' + sys.version.split('\n')[0])
