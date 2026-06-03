From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] home-assistant-custom-components.meshcore_ha: init at 2.1.3
Date: Wed, 03 Jun 2026 14:07:33 +0000
Message-ID: <440915.c4613217866@nixpkgs.nixlore.dev>
In-Reply-To: <440915@nixpkgs.nixlore.dev>
References: <440915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440915#issuecomment-4613217866
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the big issue here was that meshcore-cli would introduce another Python interpreter when consumed in the component package and that broke the manifest check hook, because it could not find the packaging dependency any more.

The fix here was to migrate the package into the python package set.
