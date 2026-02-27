From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/27] nixos/kopia/repository: document SFTP passwordFile cmdline-leak risk
Date: Fri, 27 Feb 2026 16:46:31 +0000
Message-ID: <494870.patch.b5f631d969fa@nixpkgs.nixlore.dev>
In-Reply-To: <494870@nixpkgs.nixlore.dev>
References: <494870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494870/commits/b5f631d969faffdf86f3f1b6e77b794d85815066
X-GitHub-Login: efficacy38
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/kopia/repository-service.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/services/backup/kopia/repository-service.nix b/nixos/modules/services/backup/kopia/repository-service.nix
index a60f9d8c1ca6..a1067eb08eef 100644
--- a/nixos/modules/services/backup/kopia/repository-service.nix
+++ b/nixos/modules/services/backup/kopia/repository-service.nix
@@ -177,6 +177,11 @@ let
           ::: {.warning}
           Password authentication is less secure than key-based authentication.
           Prefer setting {option}`keyFile` with an SSH private key instead.
+
+          The password is briefly exposed in `/proc/<pid>/cmdline` during
+          `kopia repository connect` (kopia's SFTP backend has no env-var
+          or file-input alternative;
+          see [kopia/kopia#5180](https://github.com/kopia/kopia/issues/5180)).
           :::
         '';
       };
