From: "Notarin" <Notarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Where should DLLs be installed?
Date: Sat, 27 Sep 2025 21:56:58 +0000
Message-ID: <431820.c3342071696@nixpkgs.nixlore.dev>
In-Reply-To: <431820@nixpkgs.nixlore.dev>
References: <431820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431820#issuecomment-3342071696
X-GitHub-Login: Notarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@greg-hellings
> You're saying that the apps should be nestled under a deeper prefix when the build target is a Windows system

It is not about it being "Deeper" or anything like that. It is about mimicking the windows fs hier the same way we mimic the *NIX fs hier for *NIX packages.
The `bin/` and `lib/` standard originates from *NIX.
I think you work on a lot of apps which emulate *NIX hier *on* windows within their install folder, thus leading to a miscommunication between us.

If your apps mimic *NIX fs standards within their own namespace, then the output would nest that mimicked hier within the windows standard program output, thus making the binary go in `Program Files/<name>/bin/`. If you're asking how to handle libs inside that emulated layer, I would say that would be at your own discretion as the packager, put it in the `lib` subdir or the `bin` subdir, doesn't matter if you ask me.
Most Windows applications do not emulate *NIX fs hier inside their own namespace. Most just have binaries and libraries there. So a typical app would be `Program Files/<name>/` with all its files in there, and if your app normally has a `bin` or a `lib` or any other dir in there, then you can do the exact same as you typically would with no changes.
That is what this issue is about, right?

If not, and it's instead about how to shoehorn *NIX practices into Windows packages, then my response is that I think such an action as a standard from us is foolish.
