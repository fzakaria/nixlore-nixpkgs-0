From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] snapcraft: switch LXD socket path to Incus socket path
Date: Wed, 17 Sep 2025 00:12:13 +0000
Message-ID: <443606.patch.1dfbb4f02001@nixpkgs.nixlore.dev>
In-Reply-To: <443606@nixpkgs.nixlore.dev>
References: <443606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443606/commits/1dfbb4f020018e3c41e7f10d7536c18e4946f58b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LXD has been removed from NixOS unstable due
to lack of maintenance, but the Incus socket
should be a drop in replacement.
---
 pkgs/by-name/sn/snapcraft/lxd-socket-path.patch | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sn/snapcraft/lxd-socket-path.patch b/pkgs/by-name/sn/snapcraft/lxd-socket-path.patch
index af732c1e0fbb..5811ae6af9f5 100644
--- a/pkgs/by-name/sn/snapcraft/lxd-socket-path.patch
+++ b/pkgs/by-name/sn/snapcraft/lxd-socket-path.patch
@@ -7,7 +7,7 @@ index 5fa4f898b..41264ebb0 100644
          )
          # This endpoint is hardcoded everywhere lxc/lxd-pkg-snap#33
 -        lxd_socket_path = "/var/snap/lxd/common/lxd/unix.socket"
-+        lxd_socket_path = "/var/lib/lxd/unix.socket"
++        lxd_socket_path = "/var/lib/incus/unix.socket"
          endpoint = "http+unix://{}".format(urllib.parse.quote(lxd_socket_path, safe=""))
          try:
              self._lxd_client: pylxd.Client = pylxd.Client(endpoint=endpoint)
