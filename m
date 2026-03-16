From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix_required_mounts.py::symlink_parents returns non-existent paths
Date: Mon, 16 Mar 2026 16:32:14 +0000
Message-ID: <497824.c4068997958@nixpkgs.nixlore.dev>
In-Reply-To: <497824@nixpkgs.nixlore.dev>
References: <497824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497824#issuecomment-4068997958
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, `resolve` will recurse and skip intermediate leaves. Hmm give me a sec

On 16 March 2026 14:36:31 UTC, Jacek Galowicz ***@***.***> wrote:
>tfc left a comment (NixOS/nixpkgs#497824)
>
>I am also running into this problem right now.
>
>if we have a path like `/foo/bar` and that contains:
>
>- `/foo/bar/a`, symlink to `b` in the same folder
>- `/foo/bar/b`
>
>it will create the path `/foo/bar/a/b`, which does not exist.
>
>It appears to me that the [`p.readlink()`](https://github.com/NixOS/nixpkgs/blob/902def17058290d43414ead808eb7c6de113f02e/pkgs/by-name/ni/nix-required-mounts/nix_required_mounts.py#L55) line could/should be a `p.resolve()` but i am not entirely sure about the semantics of the whole program. Tried to contact you to ask about more details.
>
