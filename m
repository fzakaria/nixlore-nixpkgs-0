From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] various: fix builds and unbreak on darwin
Date: Mon, 02 Nov 2026 19:31:22 +0000
Message-ID: <581583.c6586510151@nixpkgs.nixlore.dev>
In-Reply-To: <581583@nixpkgs.nixlore.dev>
References: <581583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581583#issuecomment-6586510151
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, and now we need a tracking bug to fix that. Packages build then they break due to some dependency changing. That means they need investigation and fixing, not disabling _en masse_.
> 
> Your "long-failing packages" went through several updates, which generally means they were building at the time of update. But if you only look for failures in Hydra, it can look like they never build.

So you'd rather keep silently wasting macOS compute resources for years instead of just marking them as broken, which would actually prompt people to investigate what's wrong with these packages?

The ones I marked as broken had been failing to build from 2018 to 2025, or never built at all. The ones that never built are usually due to packaging mistakes or missing platform restrictions.

Take a look at my suggestions in https://github.com/NixOS/nixpkgs/pull/581955 for example. Each of those needs a proper fix to build reliably. Just because a package works on your machine right now doesn't mean it will actually build on Hydra or even on your computer the next time a dependency changes or there is an update. I don't think users want an unreliable, broken system.
