From: "zhuher" <zhuher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.formats.toml: strings are generated in single quotes, which isn't recognized by some programs
Date: Sun, 03 May 2026 11:27:19 +0000
Message-ID: <513610.c4366052054@nixpkgs.nixlore.dev>
In-Reply-To: <513610@nixpkgs.nixlore.dev>
References: <513610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513610#issuecomment-4366052054
X-GitHub-Login: zhuher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe something roughly like
```nix
a = "text";
# =>
# a = "text"
# chose '@' as a char that is invalid for a TOML bare key
b = {
    "@literal" = true; # the default is false
    "@value" = "text";
};
# =>
# b = 'text'
c = {
    ''"@literal"'' = true;
    ''"@value"'' = "text";
};
# =>
# c."@literal" = true
# c."@value" = "text"
d = {
    "@literal" = true;
    "@value" = {
        two = "single";
        three = "single as well";
        one = {
            "@literal" = false;
            "@value" = "double!";
        };
    };
};
# =>
# d.one = "double!"
# d.two = 'single'
# d.three = 'single as well'
```
should be the case?
