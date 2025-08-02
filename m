From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/system/service/systemd: bash here-document syntax causes inconsistent behavior
Date: Sat, 02 Aug 2025 02:39:33 +0000
Message-ID: <430135.c3146150222@nixpkgs.nixlore.dev>
In-Reply-To: <430135@nixpkgs.nixlore.dev>
References: <430135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430135#issuecomment-3146150222
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't seem like a systemd or even a nixpkgs issue. It seems like your indentation in your multiline string wasn't right. If I create a file like this:
```nix
with import <nixpkgs> {};
writeShellScript "foo" ''
          set -e

          mkdir -p "/var/test"
          
          touch "/var/test/file.txt"
          
          cat << EOF > "/var/test/file.txt"
          This is some text
          EOF
        ''
```
and build it, the result is this script:
```
#!/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash
set -e

mkdir -p "/var/test"

touch "/var/test/file.txt"

cat << EOF > "/var/test/file.txt"
This is some text
EOF

```
And if I run it, `/var/test/file.txt` just says
```
This is some text
```
with no added indentation or `EOF`.

If you got the indentation wrong, e.g. if some of your lines are indented with spaces and some are indented with tabs, then Nix's multiline string syntax will get confused and insert a lot of incorrect indentation into the resulting string value. From the manual:

> This kind of string literal intelligently strips indentation from the start of each line. To be precise, it strips from each line a number of spaces equal to the minimal indentation of the string as a whole (disregarding the indentation of empty lines).

And that only works for spaces; it doesn't handle tabs this way in any case.
