From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-desktop: expose OpenGL driver path to thumbnail sandbox
Date: Mon, 24 Aug 2026 21:50:22 +0000
Message-ID: <547115.r5012880666@nixpkgs.nixlore.dev>
In-Reply-To: <547115@nixpkgs.nixlore.dev>
References: <547115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547115#pullrequestreview-5012880666
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding the new read-only bind doesn't look problematic to me at first glance given that upstream binds `/usr` (which we patch out), which is where the contents of `/run/opengl-driver` on NixOS should reside on FHS-based distros. So we wouldn't extend the scope beyond upstream's intent here.

However I wonder if there's a way to force f3d to use software rendering / not require access to `/run/opengl-driver` in the first place.
