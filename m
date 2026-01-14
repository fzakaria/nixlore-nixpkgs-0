From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libbluray: enable all features by default
Date: Wed, 14 Jan 2026 02:17:13 +0000
Message-ID: <469552.c3747381624@nixpkgs.nixlore.dev>
In-Reply-To: <469552@nixpkgs.nixlore.dev>
References: <469552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469552#issuecomment-3747381624
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm actually seeing the closure go from 40.11 MiB to 860.81

Yes this was changed recently in https://github.com/NixOS/nixpkgs/pull/370686. Bluray menus have always required Java, so the smaller closure size was a bug.

> so gvfs is the reason why so many packages depend on libbluray

ffmpeg is, anecdotally, also a big dependent of libbluray (since it is included in ffmpeg-headless).

---

Personally, I don’t think this change should be made. Instead I think it should just be as was laid-out in https://github.com/NixOS/nixpkgs/pull/455710: using libbluray-full in media players or other strong use-cases. Even ffmpeg-full seems perhaps a bit of a stretch to have use libbluray-full currently (but really consumers of it should avoid depending on it).
