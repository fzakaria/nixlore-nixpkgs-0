From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-bad: don't build with gtk3 by default
Date: Tue, 23 Jun 2026 20:38:01 +0000
Message-ID: <459808.c4783252813@nixpkgs.nixlore.dev>
In-Reply-To: <459808@nixpkgs.nixlore.dev>
References: <459808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459808#issuecomment-4783252813
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll go ahead and merge this one too. If it causes trouble we can revert.

On arch, gtk3 is only a build time dependency. The only way this can explode at runtime is if something attempts to dynamically load the non-existing plugin, in which case we may have to revert or supply a gst-bad with an overridden gtk support flag until the revert passes staging (or see if there is some other workaround).

I did check some gtk-based video displays directly linking against gst-bad (such as totem) still work, and didn't find any obvious issues.
