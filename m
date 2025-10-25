From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs: skip test-inspector-ip-detection on darwin
Date: Sat, 25 Oct 2025 03:51:18 +0000
Message-ID: <455438.patch.66eb996ee60e@nixpkgs.nixlore.dev>
In-Reply-To: <455438@nixpkgs.nixlore.dev>
References: <455438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455438/commits/66eb996ee60eef818861f48b4789864e805099ee
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It may fail depending on host configuration. Skipping for Darwin only
because it was reported as problematic by Darwin Nix users only so far.

Fixes #350410
---
 pkgs/development/web/nodejs/nodejs.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
index a81592ee05d8..85c255d35522 100644
--- a/pkgs/development/web/nodejs/nodejs.nix
+++ b/pkgs/development/web/nodejs/nodejs.nix
@@ -409,6 +409,14 @@ let
 
               # This is failing on newer macOS versions, no fix has yet been provided upstream:
               "test-cluster-dgram-1"
+
+              # httpGet may misbehave (ETIMEDOUT, ECONNRESET...) on MacOS
+              # depending on network setup (dns, dualstack, etc.).
+              # See: https://github.com/NixOS/nixpkgs/issues/350410
+              #
+              # Others reported issues with the method outside Nix too:
+              # https://github.com/nodejs/help/issues/4352
+              "test-inspector-ip-detection"
             ]
             ++ lib.optionals stdenv.hostPlatform.isMusl [
               # Doesn't work in sandbox on x86_64.
