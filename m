From: =?utf-8?q?Gr=C3=A9gory_marti?= <greg.marti@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fetch instance-id in ec2 metadata fetcher
Date: Fri, 21 Nov 2025 08:10:05 +0000
Message-ID: <463679.patch.54bcbeac5aaf@nixpkgs.nixlore.dev>
In-Reply-To: <463679@nixpkgs.nixlore.dev>
References: <463679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463679/commits/54bcbeac5aaf6c5a7538b7795a07d4006f48542a
X-GitHub-Login: gmarti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/ec2-metadata-fetcher.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/virtualisation/ec2-metadata-fetcher.sh b/nixos/modules/virtualisation/ec2-metadata-fetcher.sh
index 66a05e7a436f..e08deea997f3 100644
--- a/nixos/modules/virtualisation/ec2-metadata-fetcher.sh
+++ b/nixos/modules/virtualisation/ec2-metadata-fetcher.sh
@@ -64,4 +64,5 @@ get_imds() {
 get_imds -o "$metaDir/ami-manifest-path" http://169.254.169.254/1.0/meta-data/ami-manifest-path
 (umask 077 && get_imds -o "$metaDir/user-data" http://169.254.169.254/1.0/user-data)
 get_imds -o "$metaDir/hostname" http://169.254.169.254/1.0/meta-data/hostname
+get_imds -o "$metaDir/instance-id" http://169.254.169.254/1.0/meta-data/instance-id
 get_imds -o "$metaDir/public-keys-0-openssh-key" http://169.254.169.254/1.0/meta-data/public-keys/0/openssh-key
