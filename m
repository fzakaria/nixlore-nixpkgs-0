From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nltk: 3.9.2 -> 3.9.4
Date: Fri, 26 Jun 2026 09:04:57 +0000
Message-ID: <534599.rc3480318383@nixpkgs.nixlore.dev>
In-Reply-To: <534599.rc3480304385@nixpkgs.nixlore.dev>
References: <534599@nixpkgs.nixlore.dev> <534599.rc3480304385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534599#discussion_r3480318383
X-GitHub-Login: bengsparks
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

I think it depends on how you install the library? It might require pkgs.linkFarm, for example, not too sure. It's very odd that this is how the authors decided to handle unwanted path traversal (instead of every other project which only patch vulnerable code...)
