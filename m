From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Fri, 27 Feb 2026 06:24:52 +0000
Message-ID: <494583.c3971058784@nixpkgs.nixlore.dev>
In-Reply-To: <494583@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583#issuecomment-3971058784
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to be clear; the code prior to the upcoming force-push (227d874) does work in most regards except for the *mgr*, since the *mgr* requires the patches for *s3select* which in that version were only passed to the C++ build, not the Python build. The force push (which should show right below this) is still in the process of being built on my local machine, and given the weird code changes I've made I'm not sure it will build, however if it does, it should fix a whole host of issues by allowing patches and src override to propagate, but I also think there should be a cleaner variant of that by building multiple packages (one of which being the source package) in a fixpoint which isn't the package itself.
