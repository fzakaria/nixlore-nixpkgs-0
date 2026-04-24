From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xr-chaperone: init at 0-unstable-2026-05-20
Date: Fri, 24 Apr 2026 16:52:34 +0000
Message-ID: <513111.c4314856894@nixpkgs.nixlore.dev>
In-Reply-To: <513111@nixpkgs.nixlore.dev>
References: <513111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513111#issuecomment-4314856894
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, looking at the build errors, Darwin wont work since the code is Linux specific. Arm64 wont work because of a type mismatch that is fixable. There is a PR for that: https://github.com/FrostyCoolSlug/xr-chaperone/pull/17
When this PR is merged, i will enable the arm platform again, until then i will make it Linux x86_64 only.

Beyond that, i found runtimeDependencies in combination with autoPatchelfHook, which is a cleaner way of letting it access libxkbcommon than using patchelf. So im switching to that method. Feedback is always welcome.
