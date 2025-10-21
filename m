From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rar: 7.01 -> 7.12; generate manpage from rar.txt
Date: Tue, 21 Oct 2025 14:06:07 +0000
Message-ID: <453045.rc2448480533@nixpkgs.nixlore.dev>
In-Reply-To: <453045.rc2448073391@nixpkgs.nixlore.dev>
References: <453045@nixpkgs.nixlore.dev> <453045.rc2448073391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453045#discussion_r2448480533
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rar/package.nix b/pkgs/by-name/ra/rar/package.nix
> @@ -48,24 +44,29 @@ stdenv.mkDerivation {
> [...]
>  
> +  postPatch = ''
> +    perl -0777 -i -pe 's/ ([\w .-]+\n) ~+\n/=head1 \U$1/g' rar.txt
> +    perl -0777 -i -pe 's/ (Copyrights)/=head1 \U$1/g;' rar.txt
> +    mv rar.txt rar.1.pod
> +    pod2man -c "RAR User's Manual" -n "RAR" -r "rar ${version}" -s 1 rar.1.pod > rar.1
> +  '';
> +

Yes, there is also some paragraphs that have one indentation and others that have another indentation. But again, it is fine for a quick reference, and at least it will always be up-to-date.
