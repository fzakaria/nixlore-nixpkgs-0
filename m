From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Where should DLLs be installed?
Date: Sat, 27 Sep 2025 21:09:31 +0000
Message-ID: <431820.c3342050199@nixpkgs.nixlore.dev>
In-Reply-To: <431820@nixpkgs.nixlore.dev>
References: <431820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431820#issuecomment-3342050199
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@greg-hellings](https://github.com/greg-hellings)
>
> > I don't think it gives preferential treatment.
>
> I think we may just agree to disagree. I understand your point, but I still disagree.

In that case I think I must be completely missing what you think is the favoritism being showed. You're saying that the apps should be nestled under a deeper prefix when the build target is a Windows system while I'm not seeing the benefit and think putting the files directly under `/nix/store/AAAA-foo/` is fine. Neither seems to be favoritism to me. What do you think is favoritism here?

>
> > Ultimately, it wouldn't solve the question of whether the GTK dll files that Xiphos depends on should be installed to `lib/` or `bin/`, though.
>
> Depends on where GTK stuff is installed normally. Which I'm pretty sure it's included in every windows app locally. So I think it should reside in the store, and be symlinked to a packages `Program Files\<name>\libgtk.dll`. At least, that is my take.

Currently then end up in `bin/libgtk.dll`. The current proposal is for them to live in `lib/libgtk.dll` instead. Putting all build products in `Program Files\<name>\` would break the applications I work on which expect to find static resources under `../share` and config in `../etc` and non-DLL library files under `../lib` relative to the application binary. And that seems to hold across other apps I have worked with as well. That is why, on Windows, the binary files end up in `C:\Program Files\<name>\bin` and resources in `C:\Program Files\<name>\share` and so forth. That makes the installation parallel to how they would get installed in `/usr` or `/usr/local` or `/opt/<name>` or `/nix/store/AAA-<name>` and is accomplished with just passing the install prefix at build time. If you want to change it to `/nix/store/AAA-<name>/Program Files/<name>/` that's fine. But it leaves unresolved the question of whether the app will put DLL files into `bin/` or `lib/`.
