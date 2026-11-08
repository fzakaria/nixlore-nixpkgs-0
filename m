From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scalable-cli: fix build failure
Date: Sun, 08 Nov 2026 12:57:30 +0000
Message-ID: <584904.r5817971983@nixpkgs.nixlore.dev>
In-Reply-To: <584904@nixpkgs.nixlore.dev>
References: <584904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584904#pullrequestreview-5817971983
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi! generally speaking, we want to link to our system version of aws-lc instead, with a patch like this:
```patch
diff --git a/pkgs/by-name/sc/scalable-cli/package.nix b/pkgs/by-name/sc/scalable-cli/package.nix
index f9293d2a5f..6e6813e406 100644
--- a/pkgs/by-name/sc/scalable-cli/package.nix
+++ b/pkgs/by-name/sc/scalable-cli/package.nix
@@ -3,6 +3,8 @@
   lib,
   nix-update-script,
   rustPlatform,
+  pkg-config,
+  aws-lc,
   versionCheckHook,
 }:

@@ -23,6 +25,10 @@

   buildFeatures = [ "channel-prod" ];

+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ aws-lc ];
+
   # Tests are written against internal dev-channel configuration and fail
   # when built with the channel-prod feature
   doCheck = false;
```

that'll help make sure that everything in nixpkgs benefits from upgrading our system aws-lc, and that if there's a security issue, we can patch it in just one place. thoughts on this approach? or is there a particular reason you are choosing to build the vendored version instead?
