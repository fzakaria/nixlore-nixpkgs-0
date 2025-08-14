From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] immich: 1.136.0 -> 1.137.3
Date: Thu, 14 Aug 2025 20:04:23 +0000
Message-ID: <432932.c3189727199@nixpkgs.nixlore.dev>
In-Reply-To: <432932@nixpkgs.nixlore.dev>
References: <432932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432932#issuecomment-3189727199
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fyi, https://github.com/NixOS/nixpkgs/pull/433127 needs to be backported as well if this is merged, to fix a build failure

Also, regarding breaking changes in Immich, we might also have a problem with the migration to vectorchord: https://github.com/NixOS/nixpkgs/pull/428568#discussion_r2265456340 (please discuss that there)

Either way, I believe this should be backported even if it's "breaking", having the mobile app out-of-sync with the server could cause problems, as evidenced by the just released [1.138](https://github.com/immich-app/immich/releases/tag/v1.138.0) version (even if in the beta timeline):
> For users that are using the beta timeline, please update your server to v1.138.0 so that the sync mechanism can work correctly. v1.138.0 of the mobile app doesn’t sync the data correctly if your server is v1.137.2 or below.

Given how fast Immich is moving, I think not backporting until November could very well be an issue.

If users still upgrading from 24.11 is a concern, I guess adding a note to the 25.05 release notes could help?
