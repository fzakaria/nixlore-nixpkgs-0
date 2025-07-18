From: "Janrupf" <Janrupf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains.jdk*: Update Jetbrains Java Runtime packages
Date: Fri, 18 Jul 2025 17:57:07 +0000
Message-ID: <426285.c3090243257@nixpkgs.nixlore.dev>
In-Reply-To: <426285@nixpkgs.nixlore.dev>
References: <426285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426285#issuecomment-3090243257
X-GitHub-Login: Janrupf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the PR!
> 
> It seems that many changes are similar to #425529. Shall we converge to one PR to reduce the work for the committers?
> 
> Maybe we can reduce this PR to an update and address the fix in #425529

The main reason I created a new PR is because I believe the changes in #425529 to be a bit too invasive. I'm not sure why there is a block which skips the `configureFlags` partially. The adding of the format `-Wno-error=...` arguments becomes redundant by updating the runtime to a newer version (these compile warnings were fixed). These are also fixed by inheriting `oldAttrs.env`.

I'm not strictly against combining these PR's, but I think the changes in this PR don't actually require the changes in  #425529
