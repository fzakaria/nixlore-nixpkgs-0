From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.fints: fix build with sandbox
Date: Sat, 30 Aug 2025 00:50:06 +0000
Message-ID: <438453.patch.d43a3b9a47c6@nixpkgs.nixlore.dev>
In-Reply-To: <438453@nixpkgs.nixlore.dev>
References: <438453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438453/commits/d43a3b9a47c64d0d2dc2aff06077e99a76fcf5d5
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python3.13-fints> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
python3.13-fints> /nix/store/gkspnzkgarw4qvbl4670p3jcbgg6psrg-python3-3.13.6/lib/python3.13/socketserver.py:457: in __init__
python3.13-fints>     self.server_bind()
python3.13-fints> /nix/store/gkspnzkgarw4qvbl4670p3jcbgg6psrg-python3-3.13.6/lib/python3.13/http/server.py:136: in server_bind
python3.13-fints>     socketserver.TCPServer.server_bind(self)
python3.13-fints> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
python3.13-fints>
python3.13-fints> self = <http.server.HTTPServer object at 0x10e9df4d0>
python3.13-fints>
python3.13-fints>     def server_bind(self):
python3.13-fints>         """Called by constructor to bind the socket.
python3.13-fints>
python3.13-fints>         May be overridden.
python3.13-fints>
python3.13-fints>         """
python3.13-fints>         if self.allow_reuse_address and hasattr(socket, "SO_REUSEADDR"):
python3.13-fints>             self.socket.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
python3.13-fints>         # Since Linux 6.12.9, SO_REUSEPORT is not allowed
python3.13-fints>         # on other address families than AF_INET/AF_INET6.
python3.13-fints>         if (
python3.13-fints>             self.allow_reuse_port and hasattr(socket, "SO_REUSEPORT")
python3.13-fints>             and self.address_family in (socket.AF_INET, socket.AF_INET6)
python3.13-fints>         ):
python3.13-fints>             self.socket.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEPORT, 1)
python3.13-fints> >       self.socket.bind(self.server_address)
python3.13-fints> E       PermissionError: [Errno 1] Operation not permitted
python3.13-fints>
python3.13-fints> /nix/store/gkspnzkgarw4qvbl4670p3jcbgg6psrg-python3-3.13.6/lib/python3.13/socketserver.py:478: PermissionError
python3.13-fints> =============================== warnings summary ===============================
---
 pkgs/development/python-modules/fints/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/fints/default.nix b/pkgs/development/python-modules/fints/default.nix
index 469416ab35f4..61128bb7e8d0 100644
--- a/pkgs/development/python-modules/fints/default.nix
+++ b/pkgs/development/python-modules/fints/default.nix
@@ -37,6 +37,8 @@ buildPythonPackage rec {
     sepaxml
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   pythonImportsCheck = [ "fints" ];
 
   nativeCheckInputs = [
