From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qtwebengine: Pin to GCC 14
Date: Wed, 14 Jan 2026 22:39:37 +0000
Message-ID: <479108.c3752022277@nixpkgs.nixlore.dev>
In-Reply-To: <479108@nixpkgs.nixlore.dev>
References: <479108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479108#issuecomment-3752022277
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So that was one of 59(?) affected packages. What about the rest? (Another one I have interest in: 'eagle'.

10 of the listed packages are just aliases for Qt WebEngine and Qt WebView themselves, 7 of them are the same packages duplicated across Python versions, 3 are aliases of packages both inside and outside the Python set. So we’re at 49 off the bat. From these, the ones I’ve spot‐checked are:

* `python3Packages.python-qt` – this is just a binding library from which we could likely disable WebEngine support, and which shouldn’t be counted on top of the packages that depend on it, which are:
  * `python3Packages.{gepetto-gui,gepetto-viewer,gepetto-viewer-corba}` – only optionally depends on PythonQt, and according to @nim65s who is involved upstream the functionality is not being used. These packages are also currently already broken due to `osgqt`, and from my understanding the software itself are in the process of being deprecated and moved away from upstream.
  * `csound-qt` – again an optional dependency for plugins, this time opt‐in and disabled by default. We could presumably either drop WebEngine from PythonQt or stop explicitly enabling PythonQt support in `csound-qt` and be fine; in this case, since the [upcoming upstream release](https://csoundqt.github.io/release700beta.html) drops PythonQt support and migrates to Qt 6, disabling it seems like the clear solution.

  Accordingly, we just dropped this in https://github.com/NixOS/nixpkgs/pull/480008.
* `python3Packages.pyqt5-stubs` – the same, except it’s also completely unused in-tree; trivially droppable.
* `python3Packages.orange-widget-base` – only used by the leaf package `python3Packages.orange3`, which isn’t listed in the report because it is broken with NumPy 2, and has therefore failed to evaluate since February. Even before that, it has failed to build the entire time we have been on Python 3.13, and last successfully built in December 2024. As far as Qt goes, upstream actually supports Qt 6 and the packaging could presumably be ported to it, but clearly this package has been broken for a long time and nobody is taking care of it.
* `python3Packages.spyder` – upstream supports Qt 6 from a quick check, so its maintainer can presumably migrate it. (That covers all the Python packages.)
* `notepadqq` – we are shipping a beta version from 2019, there has been a [README warning about the package not being actively maintained](https://github.com/notepadqq/notepadqq/commit/b426303b5df28b63b6316308927f62db072c27e6) since 2023, and [this was strengthened in December](https://github.com/notepadqq/notepadqq/commit/5d2a96a2a828dbc68f4b04c5031150b8a1bcbe8c) to say that crashes have been reported with newer library versions. There’s little reason to expect the situation will ever get better for this package.
* `globalprotect-openconnect` – was rewritten in Rust with Tauri upstream, which had a stable release in February 2024. We are instead shipping a version from January 2023(!). Clearly resolvable, but also clearly not getting any maintenance attention in Nixpkgs – which is a bit concerning for a VPN client.
* `stremio` – we’re on a version from March 2024, although there have been a few upstream releases since. Upstream appear to have moved active development to a [Rust rewrite](https://github.com/Stremio/stremio-linux-shell) currently in beta, and are actively distributing it via the FlatHub beta repository. It would make sense to package that as a replacement for the Qt 5 version if there is interest. This is the package that led to the linked issue report.
* `whatsie` – dormant upstream for a year, a very dangerous thing to run with such a vulnerable browser engine, and can be replaced by at least the web client (I didn’t assess the other clients listed on the Arch wiki in depth, so it’s possible there are other contemporary alternatives that could be packaged too).
* `qutebrowser-qt5` – a browser for untrusted web content. *Nobody* should be using this – and as we have a `qutebrowser` using Qt 6, there’s no reason to.
* `lomiri.morph-browser` – as per `qutebrowser-qt5`, although it seems that upstream has optional Qt 6 support and they are [actively working on improving it](https://gitlab.com/ubports/development/core/morph-browser/-/commits/main?ref_type=HEADS). Depending on the status here, we could either switch it to Qt 6 now, or restore the package once it’s sufficiently matured. AIUI, Lomiri is a fork of Canonical’s abandoned Unity 8/Ubuntu Touch stack, and has had trouble keeping up with Qt 6 in general.
* `eagle` – last upstream release in 2020. Autodesk [announced in 2023](https://www.autodesk.com/support/technical/article/caas/sfdcarticles/sfdcarticles/Autodesk-EAGLE-Announcement-Next-steps-and-FAQ.html) that they were discontinuing it in favour of Autodesk Fusion over the next several years. By June 2026 – around the release date of 26.05 – it will be completely out of support, licensing will no longer be active, and it will be unavailable for download. So clearly things are not going to change here, and our existing package will likely break in the next few months regardless. With that said, it pulls in `qtwebengine` specifically because it goes to some effort to devendor the bundled library dependencies – at a pinch, we could probably allow it to use its bundled versions and move `meta.knownVulnerabilities` down to it, though given the upstream support status I’m not sure it makes sense to keep this in the tree regardless.

So that’s 15 out of 49, divided into 3 library packages that shouldn’t be counted separately, 4 packages where the dependency is optional and trivially removable (3 of which are currently broken anyway), 2 packages where the latest upstream versions support Qt 6, 2 packages where upstream has abandoned Qt altogether, 3 packages abandoned upstream, and 1 browser that is an acute hazard to use for anything (but that is migrating to Qt 6 anyway).

The reason we marked Qt 5 WebEngine vulnerable rather than removing it outright was because it affected the stable release, and to to give time for some widely‐used packages that weren’t exposing it to untrusted web content time to migrate (e.g. Jellyfin); I’d say that has now happened. I haven’t assessed the remaining 34 packages in depth, of course, but I think this is more than sufficient effort to support my assumption that the vast majority of packages that will ever migrate off Qt 5 WebEngine have already done so, and the burden of proof is to demonstrate that holding off for another release cycle would make a difference.

> Forever is impossible, agreed, but we have a PR now to allow 59 software packages to work for (probably) 6 more months. And it requires opt-in to accept the security risk, so it's not like we _recommend_ using this software.
> 
> I don't think we should recommend users to run old pinned nixpkgs.

The Qt/KDE maintainers no longer wish to maintain Qt 5 in general and plan to drop it, so everything that uses Qt 5 WebEngine is already going to break at some point soon by default, and triaging bug reports and fix PRs takes up time from their other work in the interim. It’s also been the consistent policy of the security team and release managers in my experience that packages marked as vulnerable are pending removal, absent remediation of upstream or downstream security issues, once load-bearing users have been dealt with, and it’s a [documented part of the release process](https://nixos.github.io/release-wiki/Feature-Freeze-Announcement.html) to remove EOL packages that won’t be supported for the life of the release where possible.

I’m not saying people should run their entire systems on old Nixpkgs, of course – I’m talking about mixing in packages that require Qt 5 WebEngine from an older version after it’s removed. As you said, I certainly wouldn’t *recommend* it; nobody should be using anything depending on Qt 5 WebEngine at all unless they absolutely cannot avoid it and know that their specific use case mitigates the risk in some way. But even the oldest, most unmaintainable piece of broken software may have some use to someone; being able to access historical packages like that where relevant is a big strength of Nix.

The usual reason that you’re better off overriding a vulnerability warning on the current version rather than getting software from an older one is getting fixes for other parts of the dependency tree, but in this case we’re talking about a browser engine that has a year’s worth of unfixed vulnerabilities, including the kind that are actively exploited in the wild by zero days; that’s as bad as it can get already, so there’s no sense worrying about the rest of the dependency tree.
