From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: XDG Base Directory Specification environment variables
Date: Tue, 20 Jan 2026 23:14:46 +0000
Message-ID: <432111.c3775386417@nixpkgs.nixlore.dev>
In-Reply-To: <432111@nixpkgs.nixlore.dev>
References: <432111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432111#issuecomment-3775386417
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am sorry, but I am pretty sure that this will blow up and will make people think that they lost their application data.

I'm yet to encounter a single application that would be broken by this change. All the software out there that I've ever dealt with falls into one of the following categories (from least compliant to most compliant):

1. "Screw your ~, it's mine now". The path to configs is hardcoded and you can't do anything about it. You cannot break it by setting env vars either.
2. "Default to ~, but you can ask me nicely". This can be things like `GOPATH`, `GRADLE_USER_HOME`, `RUSTUP_HOME` and others environment variables; `wget --hsts-file`, `svn --config-dir` cli options; configuration entries like Nix's `use-xdg-base-directories = true`. These have to be dealt with separately and won't be affected by this PR.
3. A thing I've seen only Haskell's "Stack" do: an env variable `STACK_XDG=1` to enable compliant behavior. Unaffected by this PR.
4. Applications that start complying only when they see an `XDG_*_HOME` set, even though according to the spec they should fallback to `~/.cache/`, `~/.config/`, etc. in those cases. These are the applications that this PR targets. I don't think I've seen an application from this category that wouldn't have fallback logic implemented to its older `~/.app_name` stuff.
5. Applications that used to clutter `~`, but started properly complying after a certain version. By "properly" I mean that they fallback to an appropriate directory even if the env var is not set. So it makes no difference whether the env var is unset (before this PR) or set to its default value (after this PR when NixOS stateVersion is high enough). As for falling back to the old `~/.app_name` if it exists, this has nothing to do with `XDG_*_HOME` vars and thus is unaffected by this PR.
6. Applications that have always complied properly. Same as №5, but without any need to account for `~/.app_name` stuff. So, unaffected.

> I am somewhat sure that other distros didn't do that when I back then used them, and I am somewhat sure that was for a reason.

Other distros don't have `system.stateVersion`. Other distros also usually comply with FHS and don't do the entire `/nix/store` thing (is there a GUIX distro?). And even if they did do it, someone would be the first one to do it and at that time no other distro would have had done it. Don't get me wrong, I understand that it makes sense to look at what others do to find out what the common practice is, but I don't think it should be a deciding factor in this case.

> We should not merge this as is, knowing that some amount of applications will not handle this well at all, while having very little need doing the change.

Say what, I'm just gonna change the default to `false` (so that the users can set it to `true` themselves at their own "risk") and thus completely unblock the PR. We can deal with the entire pain of changing the defaults later, considering how atrocious review times occasionally get with nixpkgs/NixOS stuff.
