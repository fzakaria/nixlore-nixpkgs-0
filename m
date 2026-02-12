From: "Artemis Tosini" <artemis.tosini@obsidian.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] epoll-shim: fix build on FreeBSD
Date: Thu, 12 Feb 2026 21:47:52 +0000
Message-ID: <489934.patch.794802b1e5d9@nixpkgs.nixlore.dev>
In-Reply-To: <489934@nixpkgs.nixlore.dev>
References: <489934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489934/commits/794802b1e5d9726e10ccd050bd1c61cc3fd460ca
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ep/epoll-shim/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ep/epoll-shim/package.nix b/pkgs/by-name/ep/epoll-shim/package.nix
index aa993d2ec8a6..b93a3e2011ce 100644
--- a/pkgs/by-name/ep/epoll-shim/package.nix
+++ b/pkgs/by-name/ep/epoll-shim/package.nix
@@ -29,6 +29,9 @@ stdenv.mkDerivation (finalAttrs: {
     "-DALLOWS_ONESHOT_TIMERS_WITH_TIMEOUT_ZERO=YES"
   ];
 
+  # fortify causes redefinition errors in the interposer
+  hardeningDisable = lib.optional stdenv.hostPlatform.isFreeBSD "fortify";
+
   # https://github.com/jiixyj/epoll-shim/issues/41
   # https://github.com/jiixyj/epoll-shim/pull/34
   doCheck = !stdenv.hostPlatform.isDarwin;
