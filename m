From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nltk: 3.9.2 -> 3.9.4
Date: Fri, 26 Jun 2026 09:02:22 +0000
Message-ID: <534599.rc3480304385@nixpkgs.nixlore.dev>
In-Reply-To: <534599.patch.b31e4206d90c@nixpkgs.nixlore.dev>
References: <534599@nixpkgs.nixlore.dev> <534599.patch.b31e4206d90c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534599#discussion_r3480304385
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nltk/default.nix b/pkgs/development/python-modules/nltk/default.nix
> @@ -1,115 +1,44 @@
> [...]
>    disabledTestPaths = [
>      "nltk/test/unit/test_downloader.py" # Touches network
>    ];
>  
>    pythonImportsCheck = [ "nltk" ];
>  
> +  # The fix for the CVE related to path traversal breaks running the tests,
> +  # because the NLTK_DATA dir is placed outside of the project's directory,

Isn't this always the case in NixOS, so all usages of the library would be broken?
