From: "robertjakub" <robertjakub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graylog-7.0: init at 7.0.5
Date: Wed, 18 Mar 2026 23:18:41 +0000
Message-ID: <500165.c4086224959@nixpkgs.nixlore.dev>
In-Reply-To: <500165@nixpkgs.nixlore.dev>
References: <500165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500165#issuecomment-4086224959
X-GitHub-Login: robertjakub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since all previously packaged versions will be removed for 26.05, I think this is a good opportunity to clean things up rather than pile on another versioned package. Concretely, I'd suggest: Drop the versioned attribute entirely. So, instead of adding `graylog-7_0`, just expose pkgs.graylog pointing directly at 7.0. The original justification for versioned names was coexistence of supported releases; that no longer applies here, especially if there is just one version available.

As today both 6.3 (Jun/26) and 7.0 (Nov/26) are supported (by vendor).  There is about half year with two versions with the release-support. 

> 
> This allows further clean-ups almost for free: A) The NixOS module `graylog.package` default can be simplified by removing the `stateVersion` condition(s). B) We can move the package definition to `pkgs/by-name`. C) This fits much better with the fact that we deploy one NixOS test instead of per-version tests, which don't fully serve their actual purpose anyway.

it's a great idea (to simplicity and support only the "latest"). but if the new release introduces breaking changes we should allow users to stick to the previous/last/supported version...  (i.e. 7.0 requires newer MongoDB base - or special configuration during the migration phase,  JAVA21). 

we definitely should move graylog to `pkgs/by-name`.  but maybe we should make (like `pkgs.netbox` or `pkgs.nextcloud`, if we still want to have all the supported versions). 

```
pkgs/.../graylog70 as pkgs.graylog70 or pkgs.graylog
pkgs/.../graylog63 as pkgs.graylog63
```

personally now I'm using the newest version (Graylog-open/Graylog-enterprise) but doing the test before... This is why I support the versioned graylog - until the 7.0 was not updated to 7.0.2 I kept `pkgs.graylog-6_3`  in production ((-;.
