From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.strings: init escapePythonBytes
Date: Tue, 04 Nov 2025 16:43:58 +0000
Message-ID: <458502.rc2491266875@nixpkgs.nixlore.dev>
In-Reply-To: <458502.rc2491005627@nixpkgs.nixlore.dev>
References: <458502@nixpkgs.nixlore.dev> <458502.rc2491005627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458502#discussion_r2491266875
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/default.nix b/ci/default.nix
> @@ -117,6 +117,14 @@ let
> [...]
> +          excludes = [
> +            # These are binary files. Without this next exclude pattern, they
> +            # would mistakenly be interpreted as text files, and
> +            # editorconfig-checker would complain that it can’t detect the
> +            # character encoding for some of them and that most of them don’t
> +            # end with a newline.
> +            "lib/byte-to-hex-table/??"
> +          ];

I had originally tried doing that, but I couldn’t figure how to declare something as binary in an EditorConfig file. I had tried creating an EditorConfig file that looks like this…
```EditorConfig
root = false

[??]
charset = unset
```
…but it didn’t work. I tried again in [this fixup commit](https://github.com/Jayman2000/nixpkgs-pr/commit/1b54f1ba4412d1ca98b92a9a8be089e64876beb0), but when I run `nix-shell --run 'treefmt --no-cache'`, it gives me errors.

Click here to show or hide the log.
<pre><samp>INFO config: searching for tree root using tree-root-file: .git-blame-ignore-revs
INFO config: tree root: /home/jayman/Documents/Home/VC/Git/Partially mine/nixpkgs/repo
INFO formatter | keep-sorted: 1024 file(s) processed in 227.221029ms
ERRO formatter | editorconfig-checker[1]: failed to apply with options '[-disable-indent-size]': exit status 1

Could not decode the unknown encoded file: lib/byte-to-hex-table/8B
charset not detected
Could not decode the unknown encoded file: lib/byte-to-hex-table/80
charset not detected
Could not decode the unknown encoded file: lib/byte-to-hex-table/81
charset not detected
Could not decode the unknown encoded file: lib/byte-to-hex-table/82
charset not detected
Could not decode the unknown encoded file: lib/byte-to-hex-table/83
charset not detected
Could not decode the unknown encoded file: lib/byte-to-hex-table/84
charset not detected
Could not decode the unknown encoded file: lib/byte-to-hex-table/85
charset not detected
Could not decode the unknown encoded file: lib/byte-to-hex-table/AB
charset not detected
Could not decode the unknown encoded file: lib/byte-to-hex-table/93
charset not detected
Could not decode the unknown encoded file: lib/byte-to-hex-table/95
charset not detected
Could not decode the unknown encoded file: lib/byte-to-hex-table/8D
charset not detected
Could not decode the unknown encoded file: lib/byte-to-hex-table/8C
charset not detected
Could not decode the unknown encoded file: lib/byte-to-hex-table/8E
charset not detected
Could not decode the unknown encoded file: lib/byte-to-hex-table/8F
charset not detected
Could not decode the unknown encoded file: lib/byte-to-hex-table/90
charset not detected
Could not decode the unknown encoded file: lib/byte-to-hex-table/91
charset not detected
Could not decode the unknown encoded file: lib/byte-to-hex-table/97
charset not detected
Could not decode the unknown encoded file: lib/byte-to-hex-table/96
charset not detected
Could not decode the unknown encoded file: lib/byte-to-hex-table/99
charset not detected
Could not decode the unknown encoded file: lib/byte-to-hex-table/9A
charset not detected
Could not decode the unknown encoded file: lib/byte-to-hex-table/98
charset not detected
Could not decode the unknown encoded file: lib/byte-to-hex-table/9B
charset not detected
Could not decode the unknown encoded file: lib/byte-to-hex-table/94
charset not detected
Could not decode the unknown encoded file: lib/byte-to-hex-table/9C
charset not detected
Could not decode the unknown encoded file: lib/byte-to-hex-table/9D
charset not detected
Could not decode the unknown encoded file: lib/byte-to-hex-table/9E
charset not detected
Could not decode the unknown encoded file: lib/byte-to-hex-table/92
charset not detected
Could not decode the unknown encoded file: lib/byte-to-hex-table/9F
charset not detected
Could not decode the unknown encoded file: lib/byte-to-hex-table/A0
charset not detected
Could not decode the unknown encoded file: lib/byte-to-hex-table/A2
charset not detected
Could not decode the unknown encoded file: lib/byte-to-hex-table/A3
charset not detected
Could not decode the unknown encoded file: lib/byte-to-hex-table/A4
charset not detected
Could not decode the unknown encoded file: lib/byte-to-hex-table/A5
charset not detected
Could not decode the unknown encoded file: lib/byte-to-hex-table/A6
charset not detected
Could not decode the unknown encoded file: lib/byte-to-hex-table/A7
charset not detected
Could not decode the unknown encoded file: lib/byte-to-hex-table/A8
charset not detected
Could not decode the unknown encoded file: lib/byte-to-hex-table/AA
charset not detected
Could not decode the unknown encoded file: lib/byte-to-hex-table/A9
charset not detected
Could not decode the unknown encoded file: lib/byte-to-hex-table/A1
charset not detected
Could not decode the unknown encoded file: lib/byte-to-hex-table/AC
charset not detected
Could not decode the unknown encoded file: lib/byte-to-hex-table/B0
charset not detected
Could not decode the unknown encoded file: lib/byte-to-hex-table/B1
charset not detected
Could not decode the unknown encoded file: lib/byte-to-hex-table/B2
charset not detected
Could not decode the unknown encoded file: lib/byte-to-hex-table/B3
charset not detected
Could not decode the unknown encoded file: lib/byte-to-hex-table/AD
charset not detected
Could not decode the unknown encoded file: lib/byte-to-hex-table/B9
charset not detected
Could not decode the unknown encoded file: lib/byte-to-hex-table/BA
charset not detected
Could not decode the unknown encoded file: lib/byte-to-hex-table/BB
charset not detected
Could not decode the unknown encoded file: lib/byte-to-hex-table/BC
charset not detected
Could not decode the unknown encoded file: lib/byte-to-hex-table/BD
charset not detected
Could not decode the unknown encoded file: lib/byte-to-hex-table/BE
charset not detected
Could not decode the unknown encoded file: lib/byte-to-hex-table/BF
charset not detected
Could not decode the unknown encoded file: lib/byte-to-hex-table/AE
charset not detected
Could not decode the unknown encoded file: lib/byte-to-hex-table/B5
Could not decode the unknown encoded file: lib/byte-to-hex-table/AF
charset not detected
Could not decode the unknown encoded file: lib/byte-to-hex-table/B6
charset not detected
charset not detected
Could not decode the unknown encoded file: lib/byte-to-hex-table/B4
charset not detected
Could not decode the unknown encoded file: lib/byte-to-hex-table/B7
charset not detected
Could not decode the unknown encoded file: lib/byte-to-hex-table/B8
charset not detected
Could not decode the unknown encoded file: lib/byte-to-hex-table/86
charset not detected
Could not decode the unknown encoded file: lib/byte-to-hex-table/87
charset not detected
Could not decode the unknown encoded file: lib/byte-to-hex-table/8A
charset not detected
Could not decode the unknown encoded file: lib/byte-to-hex-table/89
charset not detected
Could not decode the unknown encoded file: lib/byte-to-hex-table/88
charset not detected
Could not decode the unknown encoded file: lib/byte-to-hex-table/F8
charset not detected
Could not decode the unknown encoded file: lib/byte-to-hex-table/F9
charset not detected
Could not decode the unknown encoded file: lib/byte-to-hex-table/FA
charset not detected
Could not decode the unknown encoded file: lib/byte-to-hex-table/FB
charset not detected
Could not decode the unknown encoded file: lib/byte-to-hex-table/FD
charset not detected
Could not decode the unknown encoded file: lib/byte-to-hex-table/FE
charset not detected
Could not decode the unknown encoded file: lib/byte-to-hex-table/FC
charset not detected
Could not decode the unknown encoded file: lib/byte-to-hex-table/FF
charset not detected
lib/byte-to-hex-table/01:
        Wrong line endings or no final newline
lib/byte-to-hex-table/02:
        Wrong line endings or no final newline
lib/byte-to-hex-table/03:
        Wrong line endings or no final newline
lib/byte-to-hex-table/04:
        Wrong line endings or no final newline
lib/byte-to-hex-table/05:
        Wrong line endings or no final newline
lib/byte-to-hex-table/06:
        Wrong line endings or no final newline
lib/byte-to-hex-table/07:
        Wrong line endings or no final newline
lib/byte-to-hex-table/08:
        Wrong line endings or no final newline
lib/byte-to-hex-table/09:
        Wrong line endings or no final newline
        1: Trailing whitespace
lib/byte-to-hex-table/0B:
        Wrong line endings or no final newline
lib/byte-to-hex-table/0C:
        Wrong line endings or no final newline
lib/byte-to-hex-table/0D:
        Wrong line endings or no final newline
        Not all lines have the correct end of line character
lib/byte-to-hex-table/0E:
        Wrong line endings or no final newline
lib/byte-to-hex-table/0F:
        Wrong line endings or no final newline
lib/byte-to-hex-table/10:
        Wrong line endings or no final newline
lib/byte-to-hex-table/11:
        Wrong line endings or no final newline
lib/byte-to-hex-table/12:
        Wrong line endings or no final newline
lib/byte-to-hex-table/13:
        Wrong line endings or no final newline
lib/byte-to-hex-table/14:
        Wrong line endings or no final newline
lib/byte-to-hex-table/15:
        Wrong line endings or no final newline
lib/byte-to-hex-table/16:
        Wrong line endings or no final newline
lib/byte-to-hex-table/17:
        Wrong line endings or no final newline
lib/byte-to-hex-table/18:
        Wrong line endings or no final newline
lib/byte-to-hex-table/19:
        Wrong line endings or no final newline
lib/byte-to-hex-table/1A:
        Wrong line endings or no final newline
lib/byte-to-hex-table/1B:
        Wrong line endings or no final newline
lib/byte-to-hex-table/1C:
        Wrong line endings or no final newline
lib/byte-to-hex-table/1D:
        Wrong line endings or no final newline
lib/byte-to-hex-table/1E:
        Wrong line endings or no final newline
lib/byte-to-hex-table/1F:
        Wrong line endings or no final newline
lib/byte-to-hex-table/20:
        Wrong line endings or no final newline
        1: Trailing whitespace
lib/byte-to-hex-table/21:
        Wrong line endings or no final newline
lib/byte-to-hex-table/22:
        Wrong line endings or no final newline
lib/byte-to-hex-table/23:
        Wrong line endings or no final newline
lib/byte-to-hex-table/24:
        Wrong line endings or no final newline
lib/byte-to-hex-table/25:
        Wrong line endings or no final newline
lib/byte-to-hex-table/26:
        Wrong line endings or no final newline
lib/byte-to-hex-table/27:
        Wrong line endings or no final newline
lib/byte-to-hex-table/28:
        Wrong line endings or no final newline
lib/byte-to-hex-table/29:
        Wrong line endings or no final newline
lib/byte-to-hex-table/2A:
        Wrong line endings or no final newline
lib/byte-to-hex-table/2B:
        Wrong line endings or no final newline
lib/byte-to-hex-table/2C:
        Wrong line endings or no final newline
lib/byte-to-hex-table/2D:
        Wrong line endings or no final newline
lib/byte-to-hex-table/2E:
        Wrong line endings or no final newline
lib/byte-to-hex-table/2F:
        Wrong line endings or no final newline
lib/byte-to-hex-table/30:
        Wrong line endings or no final newline
lib/byte-to-hex-table/31:
        Wrong line endings or no final newline
lib/byte-to-hex-table/32:
        Wrong line endings or no final newline
lib/byte-to-hex-table/33:
        Wrong line endings or no final newline
lib/byte-to-hex-table/34:
        Wrong line endings or no final newline
lib/byte-to-hex-table/35:
        Wrong line endings or no final newline
lib/byte-to-hex-table/36:
        Wrong line endings or no final newline
lib/byte-to-hex-table/37:
        Wrong line endings or no final newline
lib/byte-to-hex-table/38:
        Wrong line endings or no final newline
lib/byte-to-hex-table/39:
        Wrong line endings or no final newline
lib/byte-to-hex-table/3A:
        Wrong line endings or no final newline
lib/byte-to-hex-table/3B:
        Wrong line endings or no final newline
lib/byte-to-hex-table/3C:
        Wrong line endings or no final newline
lib/byte-to-hex-table/3D:
        Wrong line endings or no final newline
lib/byte-to-hex-table/3E:
        Wrong line endings or no final newline
lib/byte-to-hex-table/3F:
        Wrong line endings or no final newline
lib/byte-to-hex-table/40:
        Wrong line endings or no final newline
lib/byte-to-hex-table/41:
        Wrong line endings or no final newline
lib/byte-to-hex-table/42:
        Wrong line endings or no final newline
lib/byte-to-hex-table/43:
        Wrong line endings or no final newline
lib/byte-to-hex-table/44:
        Wrong line endings or no final newline
lib/byte-to-hex-table/45:
        Wrong line endings or no final newline
lib/byte-to-hex-table/46:
        Wrong line endings or no final newline
lib/byte-to-hex-table/47:
        Wrong line endings or no final newline
lib/byte-to-hex-table/48:
        Wrong line endings or no final newline
lib/byte-to-hex-table/49:
        Wrong line endings or no final newline
lib/byte-to-hex-table/4A:
        Wrong line endings or no final newline
lib/byte-to-hex-table/4B:
        Wrong line endings or no final newline
lib/byte-to-hex-table/4C:
        Wrong line endings or no final newline
lib/byte-to-hex-table/4D:
        Wrong line endings or no final newline
lib/byte-to-hex-table/4E:
        Wrong line endings or no final newline
lib/byte-to-hex-table/4F:
        Wrong line endings or no final newline
lib/byte-to-hex-table/50:
        Wrong line endings or no final newline
lib/byte-to-hex-table/51:
        Wrong line endings or no final newline
lib/byte-to-hex-table/52:
        Wrong line endings or no final newline
lib/byte-to-hex-table/53:
        Wrong line endings or no final newline
lib/byte-to-hex-table/54:
        Wrong line endings or no final newline
lib/byte-to-hex-table/55:
        Wrong line endings or no final newline
lib/byte-to-hex-table/56:
        Wrong line endings or no final newline
lib/byte-to-hex-table/57:
        Wrong line endings or no final newline
lib/byte-to-hex-table/58:
        Wrong line endings or no final newline
lib/byte-to-hex-table/59:
        Wrong line endings or no final newline
lib/byte-to-hex-table/5A:
        Wrong line endings or no final newline
lib/byte-to-hex-table/5B:
        Wrong line endings or no final newline
lib/byte-to-hex-table/5C:
        Wrong line endings or no final newline
lib/byte-to-hex-table/5D:
        Wrong line endings or no final newline
lib/byte-to-hex-table/5E:
        Wrong line endings or no final newline
lib/byte-to-hex-table/5F:
        Wrong line endings or no final newline
lib/byte-to-hex-table/60:
        Wrong line endings or no final newline
lib/byte-to-hex-table/61:
        Wrong line endings or no final newline
lib/byte-to-hex-table/62:
        Wrong line endings or no final newline
lib/byte-to-hex-table/63:
        Wrong line endings or no final newline
lib/byte-to-hex-table/64:
        Wrong line endings or no final newline
lib/byte-to-hex-table/65:
        Wrong line endings or no final newline
lib/byte-to-hex-table/66:
        Wrong line endings or no final newline
lib/byte-to-hex-table/67:
        Wrong line endings or no final newline
lib/byte-to-hex-table/68:
        Wrong line endings or no final newline
lib/byte-to-hex-table/69:
        Wrong line endings or no final newline
lib/byte-to-hex-table/6A:
        Wrong line endings or no final newline
lib/byte-to-hex-table/6B:
        Wrong line endings or no final newline
lib/byte-to-hex-table/6C:
        Wrong line endings or no final newline
lib/byte-to-hex-table/6D:
        Wrong line endings or no final newline
lib/byte-to-hex-table/6E:
        Wrong line endings or no final newline
lib/byte-to-hex-table/6F:
        Wrong line endings or no final newline
lib/byte-to-hex-table/70:
        Wrong line endings or no final newline
lib/byte-to-hex-table/71:
        Wrong line endings or no final newline
lib/byte-to-hex-table/72:
        Wrong line endings or no final newline
lib/byte-to-hex-table/73:
        Wrong line endings or no final newline
lib/byte-to-hex-table/74:
        Wrong line endings or no final newline
lib/byte-to-hex-table/75:
        Wrong line endings or no final newline
lib/byte-to-hex-table/76:
        Wrong line endings or no final newline
lib/byte-to-hex-table/77:
        Wrong line endings or no final newline
lib/byte-to-hex-table/78:
        Wrong line endings or no final newline
lib/byte-to-hex-table/79:
        Wrong line endings or no final newline
lib/byte-to-hex-table/7A:
        Wrong line endings or no final newline
lib/byte-to-hex-table/7B:
        Wrong line endings or no final newline
lib/byte-to-hex-table/7C:
        Wrong line endings or no final newline
lib/byte-to-hex-table/7D:
        Wrong line endings or no final newline
lib/byte-to-hex-table/7E:
        Wrong line endings or no final newline
lib/byte-to-hex-table/7F:
        Wrong line endings or no final newline
lib/byte-to-hex-table/80:
        Wrong line endings or no final newline
lib/byte-to-hex-table/81:
        Wrong line endings or no final newline
lib/byte-to-hex-table/82:
        Wrong line endings or no final newline
lib/byte-to-hex-table/83:
        Wrong line endings or no final newline
lib/byte-to-hex-table/84:
        Wrong line endings or no final newline
lib/byte-to-hex-table/85:
        Wrong line endings or no final newline
lib/byte-to-hex-table/86:
        Wrong line endings or no final newline
lib/byte-to-hex-table/87:
        Wrong line endings or no final newline
lib/byte-to-hex-table/88:
        Wrong line endings or no final newline
lib/byte-to-hex-table/89:
        Wrong line endings or no final newline
lib/byte-to-hex-table/8A:
        Wrong line endings or no final newline
lib/byte-to-hex-table/8B:
        Wrong line endings or no final newline
lib/byte-to-hex-table/8C:
        Wrong line endings or no final newline
lib/byte-to-hex-table/8D:
        Wrong line endings or no final newline
lib/byte-to-hex-table/8E:
        Wrong line endings or no final newline
lib/byte-to-hex-table/8F:
        Wrong line endings or no final newline
lib/byte-to-hex-table/90:
        Wrong line endings or no final newline
lib/byte-to-hex-table/91:
        Wrong line endings or no final newline
lib/byte-to-hex-table/92:
        Wrong line endings or no final newline
lib/byte-to-hex-table/93:
        Wrong line endings or no final newline
lib/byte-to-hex-table/94:
        Wrong line endings or no final newline
lib/byte-to-hex-table/95:
        Wrong line endings or no final newline
lib/byte-to-hex-table/96:
        Wrong line endings or no final newline
lib/byte-to-hex-table/97:
        Wrong line endings or no final newline
lib/byte-to-hex-table/98:
        Wrong line endings or no final newline
lib/byte-to-hex-table/99:
        Wrong line endings or no final newline
lib/byte-to-hex-table/9A:
        Wrong line endings or no final newline
lib/byte-to-hex-table/9B:
        Wrong line endings or no final newline
lib/byte-to-hex-table/9C:
        Wrong line endings or no final newline
lib/byte-to-hex-table/9D:
        Wrong line endings or no final newline
lib/byte-to-hex-table/9E:
        Wrong line endings or no final newline
lib/byte-to-hex-table/9F:
        Wrong line endings or no final newline
lib/byte-to-hex-table/A0:
        Wrong line endings or no final newline
lib/byte-to-hex-table/A1:
        Wrong line endings or no final newline
lib/byte-to-hex-table/A2:
        Wrong line endings or no final newline
lib/byte-to-hex-table/A3:
        Wrong line endings or no final newline
lib/byte-to-hex-table/A4:
        Wrong line endings or no final newline
lib/byte-to-hex-table/A5:
        Wrong line endings or no final newline
lib/byte-to-hex-table/A6:
        Wrong line endings or no final newline
lib/byte-to-hex-table/A7:
        Wrong line endings or no final newline
lib/byte-to-hex-table/A8:
        Wrong line endings or no final newline
lib/byte-to-hex-table/A9:
        Wrong line endings or no final newline
lib/byte-to-hex-table/AA:
        Wrong line endings or no final newline
lib/byte-to-hex-table/AB:
        Wrong line endings or no final newline
lib/byte-to-hex-table/AC:
        Wrong line endings or no final newline
lib/byte-to-hex-table/AD:
        Wrong line endings or no final newline
lib/byte-to-hex-table/AE:
        Wrong line endings or no final newline
lib/byte-to-hex-table/AF:
        Wrong line endings or no final newline
lib/byte-to-hex-table/B0:
        Wrong line endings or no final newline
lib/byte-to-hex-table/B1:
        Wrong line endings or no final newline
lib/byte-to-hex-table/B2:
        Wrong line endings or no final newline
lib/byte-to-hex-table/B3:
        Wrong line endings or no final newline
lib/byte-to-hex-table/B4:
        Wrong line endings or no final newline
lib/byte-to-hex-table/B5:
        Wrong line endings or no final newline
lib/byte-to-hex-table/B6:
        Wrong line endings or no final newline
lib/byte-to-hex-table/B7:
        Wrong line endings or no final newline
lib/byte-to-hex-table/B8:
        Wrong line endings or no final newline
lib/byte-to-hex-table/B9:
        Wrong line endings or no final newline
lib/byte-to-hex-table/BA:
        Wrong line endings or no final newline
lib/byte-to-hex-table/BB:
        Wrong line endings or no final newline
lib/byte-to-hex-table/BC:
        Wrong line endings or no final newline
lib/byte-to-hex-table/BD:
        Wrong line endings or no final newline
lib/byte-to-hex-table/BE:
        Wrong line endings or no final newline
lib/byte-to-hex-table/BF:
        Wrong line endings or no final newline
lib/byte-to-hex-table/C0:
        Wrong line endings or no final newline
lib/byte-to-hex-table/C1:
        Wrong line endings or no final newline
lib/byte-to-hex-table/C2:
        Wrong line endings or no final newline
lib/byte-to-hex-table/C3:
        Wrong line endings or no final newline
lib/byte-to-hex-table/C4:
        Wrong line endings or no final newline
lib/byte-to-hex-table/C5:
        Wrong line endings or no final newline
lib/byte-to-hex-table/C6:
        Wrong line endings or no final newline
lib/byte-to-hex-table/C7:
        Wrong line endings or no final newline
lib/byte-to-hex-table/C8:
        Wrong line endings or no final newline
lib/byte-to-hex-table/C9:
        Wrong line endings or no final newline
lib/byte-to-hex-table/CA:
        Wrong line endings or no final newline
lib/byte-to-hex-table/CB:
        Wrong line endings or no final newline
lib/byte-to-hex-table/CC:
        Wrong line endings or no final newline
lib/byte-to-hex-table/CD:
        Wrong line endings or no final newline
lib/byte-to-hex-table/CE:
        Wrong line endings or no final newline
lib/byte-to-hex-table/CF:
        Wrong line endings or no final newline
lib/byte-to-hex-table/D0:
        Wrong line endings or no final newline
lib/byte-to-hex-table/D1:
        Wrong line endings or no final newline
lib/byte-to-hex-table/D2:
        Wrong line endings or no final newline
lib/byte-to-hex-table/D3:
        Wrong line endings or no final newline
lib/byte-to-hex-table/D4:
        Wrong line endings or no final newline
lib/byte-to-hex-table/D5:
        Wrong line endings or no final newline
lib/byte-to-hex-table/D6:
        Wrong line endings or no final newline
lib/byte-to-hex-table/D7:
        Wrong line endings or no final newline
lib/byte-to-hex-table/D8:
        Wrong line endings or no final newline
lib/byte-to-hex-table/D9:
        Wrong line endings or no final newline
lib/byte-to-hex-table/DA:
        Wrong line endings or no final newline
lib/byte-to-hex-table/DB:
        Wrong line endings or no final newline
lib/byte-to-hex-table/DC:
        Wrong line endings or no final newline
lib/byte-to-hex-table/DD:
        Wrong line endings or no final newline
lib/byte-to-hex-table/DE:
        Wrong line endings or no final newline
lib/byte-to-hex-table/DF:
        Wrong line endings or no final newline
lib/byte-to-hex-table/E0:
        Wrong line endings or no final newline
lib/byte-to-hex-table/E1:
        Wrong line endings or no final newline
lib/byte-to-hex-table/E2:
        Wrong line endings or no final newline
lib/byte-to-hex-table/E3:
        Wrong line endings or no final newline
lib/byte-to-hex-table/E4:
        Wrong line endings or no final newline
lib/byte-to-hex-table/E5:
        Wrong line endings or no final newline
lib/byte-to-hex-table/E6:
        Wrong line endings or no final newline
lib/byte-to-hex-table/E7:
        Wrong line endings or no final newline
lib/byte-to-hex-table/E8:
        Wrong line endings or no final newline
lib/byte-to-hex-table/E9:
        Wrong line endings or no final newline
lib/byte-to-hex-table/EA:
        Wrong line endings or no final newline
lib/byte-to-hex-table/EB:
        Wrong line endings or no final newline
lib/byte-to-hex-table/EC:
        Wrong line endings or no final newline
lib/byte-to-hex-table/ED:
        Wrong line endings or no final newline
lib/byte-to-hex-table/EE:
        Wrong line endings or no final newline
lib/byte-to-hex-table/EF:
        Wrong line endings or no final newline
lib/byte-to-hex-table/F0:
        Wrong line endings or no final newline
lib/byte-to-hex-table/F1:
        Wrong line endings or no final newline
lib/byte-to-hex-table/F2:
        Wrong line endings or no final newline
lib/byte-to-hex-table/F3:
        Wrong line endings or no final newline
lib/byte-to-hex-table/F4:
        Wrong line endings or no final newline
lib/byte-to-hex-table/F5:
        Wrong line endings or no final newline
lib/byte-to-hex-table/F6:
        Wrong line endings or no final newline
lib/byte-to-hex-table/F7:
        Wrong line endings or no final newline
lib/byte-to-hex-table/F8:
        Wrong line endings or no final newline
lib/byte-to-hex-table/F9:
        Wrong line endings or no final newline
lib/byte-to-hex-table/FA:
        Wrong line endings or no final newline
lib/byte-to-hex-table/FB:
        Wrong line endings or no final newline
lib/byte-to-hex-table/FC:
        Wrong line endings or no final newline
lib/byte-to-hex-table/FD:
        Wrong line endings or no final newline
lib/byte-to-hex-table/FE:
        Wrong line endings or no final newline
lib/byte-to-hex-table/FF:
        Wrong line endings or no final newline

257 errors found

INFO formatter | nixf-diagnose: 1024 file(s) processed in 2.379583219s
INFO formatter | nixf-diagnose: 1024 file(s) processed in 2.254464638s
INFO formatter | nixf-diagnose: 1024 file(s) processed in 2.299400217s
INFO formatter | nixf-diagnose: 1024 file(s) processed in 2.411997512s
INFO formatter | keep-sorted: 1024 file(s) processed in 54.053624ms
INFO formatter | nixf-diagnose: 1024 file(s) processed in 2.341193429s
INFO formatter | keep-sorted: 1024 file(s) processed in 74.671454ms
INFO formatter | nixf-diagnose: 1024 file(s) processed in 2.415197362s
INFO formatter | keep-sorted: 1024 file(s) processed in 79.127639ms
INFO formatter | nixf-diagnose: 1024 file(s) processed in 2.315462951s
INFO formatter | nixf-diagnose: 1024 file(s) processed in 2.462496653s
INFO formatter | keep-sorted: 1024 file(s) processed in 37.377497ms
INFO formatter | nixf-diagnose: 1024 file(s) processed in 2.194090466s
INFO formatter | keep-sorted: 1024 file(s) processed in 51.362363ms
INFO formatter | keep-sorted: 1024 file(s) processed in 52.327829ms
INFO formatter | nixf-diagnose: 1024 file(s) processed in 2.454015017s
INFO formatter | nixf-diagnose: 1024 file(s) processed in 2.308390714s
INFO formatter | keep-sorted: 1024 file(s) processed in 51.756377ms
INFO formatter | keep-sorted: 1024 file(s) processed in 34.989322ms
INFO formatter | keep-sorted: 1024 file(s) processed in 116.472437ms
INFO formatter | keep-sorted: 1024 file(s) processed in 92.17496ms
INFO formatter | keep-sorted: 1024 file(s) processed in 477.185397ms
INFO formatter | nixf-diagnose: 1024 file(s) processed in 720.903549ms
INFO formatter | keep-sorted: 1024 file(s) processed in 41.886761ms
INFO formatter | nixfmt: 1024 file(s) processed in 4.770201896s
INFO formatter | nixfmt: 1024 file(s) processed in 5.039578375s
INFO formatter | nixfmt: 1024 file(s) processed in 5.2180139s
INFO formatter | nixfmt: 1024 file(s) processed in 5.280743743s
INFO formatter | nixfmt: 1024 file(s) processed in 5.229143892s
INFO formatter | editorconfig-checker[1]: 1024 file(s) processed in 900.06443ms
INFO formatter | editorconfig-checker[1]: 1024 file(s) processed in 1.048152696s
INFO formatter | editorconfig-checker[1]: 1024 file(s) processed in 1.034996847s
INFO formatter | editorconfig-checker[1]: 1024 file(s) processed in 1.159088213s
INFO formatter | nixf-diagnose: 1024 file(s) processed in 909.290234ms
INFO formatter | nixfmt: 1024 file(s) processed in 6.016298827s
INFO formatter | editorconfig-checker[1]: 1024 file(s) processed in 1.370914498s
INFO formatter | keep-sorted: 1024 file(s) processed in 111.514432ms
INFO formatter | nixf-diagnose: 1024 file(s) processed in 1.199008115s
INFO formatter | keep-sorted: 1024 file(s) processed in 107.853614ms
INFO formatter | nixf-diagnose: 1024 file(s) processed in 1.060363598s
INFO formatter | nixf-diagnose: 1024 file(s) processed in 951.161197ms
INFO formatter | keep-sorted: 1024 file(s) processed in 60.975468ms
INFO formatter | keep-sorted: 1024 file(s) processed in 48.258938ms
INFO formatter | nixf-diagnose: 1024 file(s) processed in 939.815396ms
INFO formatter | keep-sorted: 1024 file(s) processed in 38.261626ms
INFO formatter | nixfmt: 1024 file(s) processed in 7.832617011s
INFO formatter | editorconfig-checker[1]: 1024 file(s) processed in 1.266707819s
INFO formatter | nixfmt: 1024 file(s) processed in 8.305335122s
INFO formatter | nixf-diagnose: 1024 file(s) processed in 745.101452ms
INFO formatter | keep-sorted: 1024 file(s) processed in 74.580183ms
INFO formatter | editorconfig-checker[1]: 1024 file(s) processed in 1.199772697s
INFO formatter | editorconfig-checker[1]: 1024 file(s) processed in 1.086921934s
INFO formatter | keep-sorted: 1024 file(s) processed in 123.367284ms
INFO formatter | nixf-diagnose: 1024 file(s) processed in 748.792693ms
INFO formatter | keep-sorted: 1024 file(s) processed in 75.845605ms
INFO formatter | editorconfig-checker[1]: 1024 file(s) processed in 1.297376694s
INFO formatter | nixf-diagnose: 1024 file(s) processed in 678.021506ms
INFO formatter | keep-sorted: 1024 file(s) processed in 38.402248ms
INFO formatter | nixfmt: 1024 file(s) processed in 4.69408628s
INFO formatter | nixfmt: 1024 file(s) processed in 4.672858625s
INFO formatter | nixfmt: 1024 file(s) processed in 5.680753271s
INFO formatter | nixfmt: 1024 file(s) processed in 5.016558916s
INFO formatter | nixfmt: 1024 file(s) processed in 5.004494964s
INFO formatter | editorconfig-checker[1]: 1024 file(s) processed in 972.89471ms
INFO formatter | editorconfig-checker[1]: 1024 file(s) processed in 1.062420769s
INFO formatter | editorconfig-checker[1]: 1024 file(s) processed in 1.060332346s
INFO formatter | editorconfig-checker[1]: 1024 file(s) processed in 1.113759688s
INFO formatter | editorconfig-checker[1]: 1024 file(s) processed in 1.477281519s
INFO formatter | nixf-diagnose: 1024 file(s) processed in 1.039698291s
INFO formatter | nixf-diagnose: 1024 file(s) processed in 1.044645157s
INFO formatter | keep-sorted: 1024 file(s) processed in 85.744706ms
INFO formatter | nixfmt: 1024 file(s) processed in 5.480944646s
INFO formatter | keep-sorted: 1024 file(s) processed in 40.716837ms
INFO formatter | nixf-diagnose: 1024 file(s) processed in 1.053118595s
INFO formatter | keep-sorted: 1024 file(s) processed in 66.705931ms
INFO formatter | nixf-diagnose: 1024 file(s) processed in 1.008534045s
INFO formatter | keep-sorted: 1024 file(s) processed in 50.812287ms
INFO formatter | nixf-diagnose: 1024 file(s) processed in 791.776533ms
INFO formatter | keep-sorted: 1024 file(s) processed in 32.258733ms
INFO formatter | editorconfig-checker[1]: 1024 file(s) processed in 1.113593081s
INFO formatter | nixfmt: 1024 file(s) processed in 4.515724902s
INFO formatter | nixf-diagnose: 1024 file(s) processed in 748.106585ms
INFO formatter | nixfmt: 1024 file(s) processed in 6.311128586s
INFO formatter | keep-sorted: 1024 file(s) processed in 65.583279ms
INFO formatter | editorconfig-checker[1]: 1024 file(s) processed in 750.731538ms
INFO formatter | editorconfig-checker[1]: 1024 file(s) processed in 876.218193ms
INFO formatter | nixfmt: 1024 file(s) processed in 17.008062304s
INFO formatter | nixfmt: 1024 file(s) processed in 17.970852758s
INFO formatter | nixf-diagnose: 1024 file(s) processed in 1.222918073s
INFO formatter | keep-sorted: 1024 file(s) processed in 59.750942ms
INFO formatter | editorconfig-checker[1]: 1024 file(s) processed in 1.274583779s
INFO formatter | nixf-diagnose: 1024 file(s) processed in 742.375801ms
INFO formatter | keep-sorted: 1024 file(s) processed in 49.435667ms
INFO formatter | nixfmt: 1024 file(s) processed in 4.997998786s
INFO formatter | nixfmt: 1024 file(s) processed in 4.603670515s
INFO formatter | nixfmt: 1024 file(s) processed in 5.358523201s
INFO formatter | editorconfig-checker[1]: 1024 file(s) processed in 1.541277171s
INFO formatter | editorconfig-checker[1]: 1024 file(s) processed in 922.457141ms
INFO formatter | editorconfig-checker[1]: 1024 file(s) processed in 943.259244ms
INFO formatter | nixf-diagnose: 1024 file(s) processed in 712.397914ms
INFO formatter | keep-sorted: 1024 file(s) processed in 60.868957ms
INFO formatter | nixfmt: 1024 file(s) processed in 5.626296064s
INFO formatter | editorconfig-checker[1]: 1024 file(s) processed in 1.151932892s
INFO formatter | nixfmt: 1024 file(s) processed in 6.169511729s
INFO formatter | nixf-diagnose: 1024 file(s) processed in 732.546656ms
INFO formatter | nixf-diagnose: 1024 file(s) processed in 754.791576ms
INFO formatter | keep-sorted: 1024 file(s) processed in 62.223094ms
INFO formatter | keep-sorted: 1024 file(s) processed in 51.757736ms
INFO formatter | nixf-diagnose: 1024 file(s) processed in 736.700947ms
INFO formatter | keep-sorted: 1024 file(s) processed in 42.284677ms
INFO formatter | nixfmt: 1024 file(s) processed in 21.244727574s
INFO formatter | editorconfig-checker[1]: 1024 file(s) processed in 1.037336331s
INFO formatter | nixf-diagnose: 1024 file(s) processed in 5.129511068s
INFO formatter | editorconfig-checker[1]: 1024 file(s) processed in 1.125004272s
INFO formatter | keep-sorted: 1024 file(s) processed in 217.4017ms
INFO formatter | nixf-diagnose: 1024 file(s) processed in 762.803142ms
INFO formatter | keep-sorted: 1024 file(s) processed in 52.178415ms
INFO formatter | nixfmt: 1024 file(s) processed in 3.543432319s
INFO formatter | nixf-diagnose: 1024 file(s) processed in 814.711466ms
INFO formatter | keep-sorted: 1024 file(s) processed in 32.795115ms
INFO formatter | editorconfig-checker[1]: 1024 file(s) processed in 1.273438986s
INFO formatter | nixfmt: 1024 file(s) processed in 22.973361356s
INFO formatter | editorconfig-checker[1]: 1024 file(s) processed in 859.398731ms
INFO formatter | nixf-diagnose: 1024 file(s) processed in 694.770634ms
INFO formatter | keep-sorted: 1024 file(s) processed in 41.695021ms
INFO formatter | nixfmt: 1024 file(s) processed in 3.88793104s
INFO formatter | nixf-diagnose: 1024 file(s) processed in 696.497405ms
INFO formatter | keep-sorted: 1024 file(s) processed in 35.805032ms
INFO formatter | editorconfig-checker[1]: 1024 file(s) processed in 1.652797814s
INFO formatter | keep-sorted: 1024 file(s) processed in 195.966382ms
INFO formatter | editorconfig-checker[1]: 1024 file(s) processed in 878.354067ms
INFO formatter | nixfmt: 1024 file(s) processed in 4.365249997s
INFO formatter | nixfmt: 1024 file(s) processed in 4.418733111s
INFO formatter | nixfmt: 1024 file(s) processed in 4.248948597s
INFO formatter | nixf-diagnose: 1024 file(s) processed in 695.142858ms
INFO formatter | keep-sorted: 1024 file(s) processed in 54.109202ms
INFO formatter | editorconfig-checker[1]: 1024 file(s) processed in 1.457756662s
INFO formatter | editorconfig-checker[1]: 1024 file(s) processed in 1.139546021s
INFO formatter | keep-sorted: 33 file(s) processed in 28.583529ms
INFO formatter | nixfmt: 1024 file(s) processed in 10.391856487s
INFO formatter | editorconfig-checker[1]: 1024 file(s) processed in 1.135322188s
INFO formatter | keep-sorted: 1 file(s) processed in 11.075196ms
INFO formatter | yamlfmt: 1 file(s) processed in 17.427963ms
INFO formatter | yamlfmt: 33 file(s) processed in 226.632647ms
INFO formatter | editorconfig-checker[1]: 1024 file(s) processed in 999.74911ms
INFO formatter | editorconfig-checker[1]: 33 file(s) processed in 155.050311ms
INFO formatter | nixfmt: 1024 file(s) processed in 4.430066423s
INFO formatter | zizmor: 1 file(s) processed in 305.387082ms
INFO formatter | editorconfig-checker[1]: 1 file(s) processed in 13.828453ms
INFO formatter | nixf-diagnose: 1024 file(s) processed in 768.291334ms
INFO formatter | actionlint: 18 file(s) processed in 255.893839ms
INFO formatter | keep-sorted: 18 file(s) processed in 10.938658ms
INFO formatter | biome: 33 file(s) processed in 179.216247ms
INFO formatter | keep-sorted: 33 file(s) processed in 12.710063ms
INFO formatter | keep-sorted: 1024 file(s) processed in 66.688087ms
INFO formatter | yamlfmt: 18 file(s) processed in 40.365009ms
INFO formatter | nixfmt: 1024 file(s) processed in 4.255522092s
INFO formatter | editorconfig-checker[1]: 33 file(s) processed in 121.839132ms
INFO formatter | keep-sorted: 2 file(s) processed in 15.133625ms
INFO formatter | zizmor: 18 file(s) processed in 453.823504ms
INFO formatter | editorconfig-checker[1]: 18 file(s) processed in 64.568398ms
INFO formatter | keep-sorted: 397 file(s) processed in 60.792029ms
INFO formatter | editorconfig-checker[1]: 1024 file(s) processed in 966.58553ms
INFO formatter | keep-sorted: 544 file(s) processed in 43.147025ms
INFO formatter | editorconfig-checker[1]: 1024 file(s) processed in 1.424600888s
INFO formatter | nixfmt: 2 file(s) processed in 782.398251ms
INFO formatter | editorconfig-checker[1]: 2 file(s) processed in 42.116503ms
INFO formatter | nixf-diagnose: 932 file(s) processed in 1.140867361s
INFO formatter | editorconfig-checker[1]: 1024 file(s) processed in 1.018722946s
INFO formatter | nixfmt: 1024 file(s) processed in 4.472065306s
INFO formatter | nixfmt: 1024 file(s) processed in 9.876613644s
INFO formatter | editorconfig-checker[1]: 397 file(s) processed in 508.688295ms
INFO formatter | keep-sorted: 932 file(s) processed in 494.552146ms
INFO formatter | nixfmt: 1024 file(s) processed in 4.260882198s
INFO formatter | editorconfig-checker[1]: 1024 file(s) processed in 495.210614ms
INFO formatter | editorconfig-checker[1]: 1024 file(s) processed in 473.438578ms
INFO formatter | editorconfig-checker[1]: 1024 file(s) processed in 337.557085ms
INFO formatter | nixfmt: 1024 file(s) processed in 3.561944448s
INFO formatter | editorconfig-checker[1]: 1024 file(s) processed in 292.364018ms
INFO formatter | nixfmt: 1024 file(s) processed in 3.483272025s
INFO formatter | editorconfig-checker[1]: 1024 file(s) processed in 310.8115ms
INFO formatter | markdown-code-runner: 544 file(s) processed in 8.086714601s
INFO formatter | editorconfig-checker[1]: 544 file(s) processed in 207.119594ms
INFO formatter | nixfmt: 932 file(s) processed in 11.241692438s
INFO formatter | editorconfig-checker[1]: 932 file(s) processed in 406.866159ms
INFO formatter | nixfmt: 1024 file(s) processed in 33.652254798s
INFO formatter | editorconfig-checker[1]: 1024 file(s) processed in 499.818313ms
traversed 49882 files
emitted 44968 files for processing
formatted 43944 files (0 changed) in 59.318s
Error: failed to finalise formatting: formatting failures detected
</samp></pre>

Looking through [the EditorConfig Web site](https://editorconfig.org), it doesn’t look like there’s a way to declare that a file is binary using an EditorConfig.
