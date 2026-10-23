From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] musl: add patch for CVE-2026-107891
Date: Fri, 23 Oct 2026 07:30:57 +0000
Message-ID: <577696.patch.054ab27ba12b@nixpkgs.nixlore.dev>
In-Reply-To: <577696@nixpkgs.nixlore.dev>
References: <577696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577696/commits/054ab27ba12b374a54ee4cf45f03d0ef5e84e37c
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Description on https://www.openwall.com/lists/musl/2026/10/21/1

(cherry picked from commit cefc7e9a4395a21306e63eeffb3b30bedf63ef53)
---
 pkgs/by-name/mu/musl/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/mu/musl/package.nix b/pkgs/by-name/mu/musl/package.nix
index a5948784c57b..0e8d3f56e3ce 100644
--- a/pkgs/by-name/mu/musl/package.nix
+++ b/pkgs/by-name/mu/musl/package.nix
@@ -104,6 +104,11 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://www.openwall.com/lists/musl/2026/04/10/3/1";
       hash = "sha256-HuKfZPnKjorXw0l3nWYf9rUhJqJ1ddNYaYE1elLEBvs=";
     })
+    (fetchurl {
+      name = "CVE-2026-107891.patch";
+      url = "https://www.openwall.com/lists/musl/2026/10/21/1/1";
+      hash = "sha256-DPAJCrQz6PntCK4DoMk6/1V8HT40cmD2KmGhAoH1Mzs=";
+    })
     # required for systemd user namespacing and oomd to work correctly on musl
     # drop next release
     # https://git.musl-libc.org/cgit/musl/commit/?id=fde29c04adbab9d5b081bf6717b5458188647f1c
