From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: devin-desktop: Runtime segfault when launching the `devin` extension (x86_64-linux)
Date: Thu, 16 Jul 2026 18:56:26 +0000
Message-ID: <541912.c4995528112@nixpkgs.nixlore.dev>
In-Reply-To: <541912@nixpkgs.nixlore.dev>
References: <541912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/541912#issuecomment-4995528112
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears I need to add `glibcxx` to the FHS environment for extensions (per the requirements on the download page), but I haven't found the right incantation. @qweered do you have any suggestions?

My latest attempt:
```
  customizeFHSEnv =
    args:
    args
    // {
      extraPkgs = lib.optionals stdenv.hostPlatform.isLinux [
        gcc-unwrapped.lib
      ];
    };
```
