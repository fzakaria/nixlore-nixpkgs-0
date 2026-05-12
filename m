From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qmake: Searches for qmlcachegen in the wrong directory
Date: Tue, 12 May 2026 10:24:22 +0000
Message-ID: <486645.c4429552465@nixpkgs.nixlore.dev>
In-Reply-To: <486645@nixpkgs.nixlore.dev>
References: <486645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486645#issuecomment-4429552465
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's not the problem, the problem is that qmake doesn't just give you relative paths, it often gives you paths that are actually hardcoded at build time, so the env trick doesn't quite work. You have to actually patch it to know where to look, and even if you do, it makes the core assumption that all the Qt bits live in the same prefix, which _also_ needs to be patched out.
