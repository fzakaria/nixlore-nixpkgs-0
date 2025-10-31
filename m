From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtkclient: Init at 2.0.1/HEAD
Date: Fri, 31 Oct 2025 21:39:37 +0000
Message-ID: <447819.c3474975139@nixpkgs.nixlore.dev>
In-Reply-To: <447819@nixpkgs.nixlore.dev>
References: <447819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447819#issuecomment-3474975139
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't want to make it appear that I'm shutting down everything you suggest, but...

No worries - this is all part of collaboration.

 
> > It might be different to upstream 50-android.rules, it's worth running a diff between the two to verify.
> 
> Good call. Diffed it to the most recent 51-android.rules at the time of update, the only downstream addition (weirdly enough) was the SuzyQable, which is from the ChromiumOS project (so there shouldn't be any relation to any MTK SoC).

Ah, so that's all good, then.

> In any case, the new [upstream system rules](https://github.com/systemd/systemd/commit/edc49209f175c354bc4055281a377a4e9dc21e6c) match the required devices by their interface IDs, so they no longer require a static list of vendor and device IDs at all.

Sounds good, but maybe we should keep the udev rules until this version of systemd has been in unstable, 25.05, and the upcoming 25.11 for a few weeks?

> > these are build dependencies of mtkclient, as defined on their README
> 
> Those are build dependencies for the python packages when installed via `pip`, I don't think they apply to our packaging situation for the following reasons:
> 
>     * `fuse` gets propagated by `fusepy`, so adding `fuse` to our build inputs is a no-op since we already depend on 
`fusepy`

Ack, that's OK.

>     * `libusb1` isn't explicitly declared as a dependency to `pyusb`, but its path gets patched into the default search path of the `pyusb` library loader

Right, that's OK.

Think we can disregard my points about build deps, then.

 
> > So that legacy references to mtkclient still work.
> 
> Did that command alias actually ever exist? As far as I can tell the script has always been called `mtk`, back to the initial v1.4 release.

Hm, maybe I was remembering wrong. Let's ignore the `mtkclient` alias then.
