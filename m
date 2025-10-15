From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thunderbird-128: mark as insecure
Date: Wed, 15 Oct 2025 12:33:03 +0000
Message-ID: <452245.patch.8b4cef4fee4b@nixpkgs.nixlore.dev>
In-Reply-To: <452245@nixpkgs.nixlore.dev>
References: <452245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452245/commits/8b4cef4fee4bda24b4f2bbb3660a9defa0680a8f
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: on master we dropped it in 23dbb5d123d8.
---
 .../applications/networking/mailreaders/thunderbird/packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/mailreaders/thunderbird/packages.nix b/pkgs/applications/networking/mailreaders/thunderbird/packages.nix
index 5b8965af4a9a..27743460e8a6 100644
--- a/pkgs/applications/networking/mailreaders/thunderbird/packages.nix
+++ b/pkgs/applications/networking/mailreaders/thunderbird/packages.nix
@@ -77,6 +77,7 @@ let
         # since Firefox 60, build on 32-bit platforms fails with "out of memory".
         # not in `badPlatforms` because cross-compilation on 64-bit machine might work.
         license = licenses.mpl20;
+        knownVulnerabilities = optional (lib.versionOlder version "129") "Thunderbird 128 has been unmaintained since August 2025";
       };
     }).override
       {
