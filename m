From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fresh-editor: add missing oniguruma to fix build
Date: Mon, 09 Nov 2026 18:09:26 +0000
Message-ID: <585026.c6747714437@nixpkgs.nixlore.dev>
In-Reply-To: <585026@nixpkgs.nixlore.dev>
References: <585026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585026#issuecomment-6747714437
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the confusion. At first, I did consider proposing that choice because nixpkgs does not need self-update anyway.

However, when I actually started working on it, I realized that disabling those tests would require turning off a broader feature (`http`). Because of that, I dropped the idea and left the features untouched. I will minimize my earlier [comment](https://github.com/NixOS/nixpkgs/pull/585026#issuecomment-6742243471) to keep the thread clean.

Both managing features and updating `checkFlags` increase the need for manual maintenance when upstream changes. To reduce this maintenance work as much as possible, in 70b4fecf4980774dd0f2f78f66cb3bfe27f1832a, I only specified the prefix `test_update_checker`. I think it makes sense for nixpkgs to skip all existing and future tests under this prefix.
