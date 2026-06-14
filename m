From: "MrQubo" <jakub.jakub.nowak@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elixir,elixir-ls,ex_doc,lfe: use same otp version (27 -> 28) as erlang
Date: Sun, 14 Jun 2026 09:27:28 +0000
Message-ID: <531598.patch.2146cd6c9d79@nixpkgs.nixlore.dev>
In-Reply-To: <531598@nixpkgs.nixlore.dev>
References: <531598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531598/commits/2146cd6c9d79b637b9d2794630a91a0e1873289c
X-GitHub-Login: MrQubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OTP version of `elixir` should be kept the same as that of `erlang`.
---
 pkgs/top-level/all-packages.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6ba3eba8821e..be7526c2bd79 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4628,21 +4628,21 @@ with pkgs;
     ;
 
   inherit (beam.packages.erlang_27.beamPackages)
-    elixir
     elixir_1_18
     elixir_1_17
-    elixir-ls
-    ex_doc
-    lfe
     ;
 
   inherit (beam.packages.erlang)
-    erlfmt
+    elixir
+    elixir-ls
     elvis-erlang
+    erlfmt
+    ex_doc
+    fetchHex
+    lfe
     rebar
     rebar3
     rebar3WithPlugins
-    fetchHex
     ;
 
   beamPackages = dontRecurseIntoAttrs beam.packages.erlang.beamPackages;
