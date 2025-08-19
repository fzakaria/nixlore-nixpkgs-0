From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rnsh: init at 0.1.5
Date: Tue, 19 Aug 2025 01:06:51 +0000
Message-ID: <430126.rc2283795079@nixpkgs.nixlore.dev>
In-Reply-To: <430126.rc2282685707@nixpkgs.nixlore.dev>
References: <430126@nixpkgs.nixlore.dev> <430126.rc2282685707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430126#discussion_r2283795079
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rn/rnsh/package.nix b/pkgs/by-name/rn/rnsh/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "acehoss";
> +    repo = pname;
> +    tag = "release/v${version}";
> +    hash = "sha256-Dog5InfCRCxqe9pXpCAPdqGbEz2SvNOGq4BvR8oM05o=";
> +  };
> +
> +  doCheck = true;

Added, but it still fails :'D :
```
       > tty_test.py:5: in <module>
       >     print(f"{stream.name:8s} " + ("tty" if os.isatty(stream.fileno()) else "not tty"))
       > E   TypeError: unsupported format string passed to NoneType.__format__
       > =============================== warnings summary ===============================
       > rnsh/docopt.py:156
       >   /build/source/rnsh/docopt.py:156: SyntaxWarning: invalid escape sequence '\S'
       >     name = re.findall('(<\S*?>)', source)[0]
       >
       > rnsh/docopt.py:157
       >   /build/source/rnsh/docopt.py:157: SyntaxWarning: invalid escape sequence '\['
       >     value = re.findall('\[default: (.*)\]', source, flags=re.I)
       >
       > rnsh/docopt.py:198
       >   /build/source/rnsh/docopt.py:198: SyntaxWarning: invalid escape sequence '\['
       >     matched = re.findall('\[default: (.*)\]', description, flags=re.I)
       >
       > rnsh/docopt.py:432
       >   /build/source/rnsh/docopt.py:432: SyntaxWarning: invalid escape sequence '\S'
       >     split = re.split('\n *(<\S+?>|-\S+?)', doc)[1:]
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > ERROR tty_test.py - TypeError: unsupported format string passed to NoneType.__format__
       > !!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
       > ========================= 4 warnings, 1 error in 0.34s =========================
```
This one doesn't seem like a missing dep, maybe tests just need to be disabled?
