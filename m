From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cef-binary: patch ANGLE libraries only before CEF 152
Date: Sat, 28 Nov 2026 15:48:49 +0000
Message-ID: <571896.c7241754750@nixpkgs.nixlore.dev>
In-Reply-To: <571896@nixpkgs.nixlore.dev>
References: <571896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571896#issuecomment-7241754750
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PSA: We should ship only [supported versions](https://chromiumembedded.github.io/cef/branches_and_building.html#current-release-branches-supported) of CEF. Shipping unsupported versions of Chromium is a security nightmare. Please don't do this. The only currently supported stable release branches are 150 and 156. Applications that use other versions should move away from them as soon as possible. Pinning CEF only worsens this situation and shouldn't be encouraged imo because it requires keeping track of multiple CEF versions in different places. We already have a bunch of ancient CEF versions floating around due to this.

So if we update to CEF 156, which would be great because that's a currently supported version of CEF, we really shouldn't hold back individual applications to CEF versions that haven't received security updates in months. For software that uses CEF via Rust bindings, I would suggest to either try to update that software to a version that uses a supported version of CEF, to patch out the version check (I've found this to work surprisingly well), or to patch the application lockfile and/or source such that the bindings require a supported version of CEF (and contact upstream about this).

(Ideally, we would introduce versioned attributes similar to what is done for Electron (or only support the LTS version) and make individual applications use these, so that they always stay up to date on their CEF versions and don't end up on outdated and therefore pretty much guaranteed-vulnerable versions of Chromium. But of course, this would require proper maintenance of CEF.)
