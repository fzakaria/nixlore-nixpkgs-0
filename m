From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtkclient: Init at 2.0.1/HEAD
Date: Thu, 16 Oct 2025 19:12:01 +0000
Message-ID: <447819.c3412490718@nixpkgs.nixlore.dev>
In-Reply-To: <447819@nixpkgs.nixlore.dev>
References: <447819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447819#issuecomment-3412490718
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't want to make it appear that I'm shutting down everything you suggest, but...

> It might be different to upstream 50-android.rules, it's worth running a diff between the two to verify.

Good call. Diffed it to the most recent 51-android.rules at the time of update, the only downstream addition (weirdly enough) was the SuzyQable, which is from the ChromiumOS project (so there shouldn't be any relation to any MTK SoC).

In any case, the new [upstream system rules](https://github.com/systemd/systemd/commit/edc49209f175c354bc4055281a377a4e9dc21e6c) match the required devices by their interface IDs, so they no longer require a static list of vendor and device IDs at all.

> these are build dependencies of mtkclient, as defined on their README

Those are build dependencies for the python packages when installed via `pip`, I don't think they apply to our packaging situation for the following reasons:
 - `fuse` gets propagated by `fusepy`, so adding `fuse` to our build inputs is a no-op since we already depend on `fusepy`
 - `libusb1` isn't explicitly declared as a dependency to `pyusb`, but its path gets patched into the default search path of the `pyusb` library loader

> So that legacy references to mtkclient still work.

Did that command alias actually ever exist? As far as I can tell the script has always been called `mtk`, back to the initial v1.4 release.
