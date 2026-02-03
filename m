From: "mulatta" <mulatta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blast: 2.14.1 -> 2.17.0
Date: Tue, 03 Feb 2026 18:00:29 +0000
Message-ID: <484505.rc2760316066@nixpkgs.nixlore.dev>
In-Reply-To: <484505.rc2759046772@nixpkgs.nixlore.dev>
References: <484505@nixpkgs.nixlore.dev> <484505.rc2759046772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484505#discussion_r2760316066
X-GitHub-Login: mulatta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blast/package.nix b/pkgs/by-name/bl/blast/package.nix
> @@ -84,9 +87,20 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    sed -i 's|^algo/blast/unit_tests$|-algo/blast/unit_tests|' scripts/projects/blast/project.lst
> +    sed -i 's|^algo/blast/blastinput/unit_test$|-algo/blast/blastinput/unit_test|' scripts/projects/blast/project.lst
> +    # Also exclude other unit tests (included via parent dirs without $ suffix)
> +    sed -i '/^objtools\/blast\/seqdb_writer$/a -objtools/blast/seqdb_writer/unit_test' scripts/projects/blast/project.lst
> +    sed -i '/^objtools\/blast\/blastdb_format$/a -objtools/blast/blastdb_format/unit_test' scripts/projects/blast/project.lst
> +    sed -i '/^objtools\/blast\/services$/a -objtools/blast/services/unit_test' scripts/projects/blast/project.lst
> +    sed -i '/^objtools\/align_format$/a -objtools/align_format/unit_test' scripts/projects/blast/project.lst
> +    sed -i '/^algo\/blast\/proteinkmer$/a -algo/blast/proteinkmer/unit_test' scripts/projects/blast/project.lst

With more investigation, i noticed that makeFlag = [ "all_projects=app/" ] let NCBI toolkit build binaries under app/. So we don't need patches
