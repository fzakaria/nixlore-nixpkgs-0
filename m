From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/by-name/README: explicitly suggest version specific override interfaces
Date: Fri, 19 Sep 2025 19:41:03 +0000
Message-ID: <444420.c3313593107@nixpkgs.nixlore.dev>
In-Reply-To: <444420@nixpkgs.nixlore.dev>
References: <444420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444420#issuecomment-3313593107
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is non-blocking feedback.

I'm sympathetic to the argument being made here — if a package is known to build with `libbar_2` and not `libbar_3`, it should depend on `libbar_2` explicitly and not promise more than it can fulfill — but I think that there are other considerations in some cases. We're currently having a disagreement in #443954 over this for JRE attributes. The JRE is an abstract dependency of some packages (the one I maintain, `maptool`, downloads a precompiled JAR and runs it with a ‘suitable’ JRE). While it may be that some JREs work better than others, I see that choice as a Nixpkgs integration concern, not as a concern of the specific package. It is an integration concern because the ‘best’ JRE depends on the set of JREs that Nixpkgs makes available — it could even be a JRE provided by a user in an overlay. It is a different situation from a package that only uses API available in `libbar_2` and not `libbar_3`, in that, as the maintainer of the `maptool` package, I don't know what specifically `maptool` requires from the JRE provided to it, and I have just gone with something that seems to work. In light of that, it is incorrect and misleading to have the `maptool` derivation depend on `temurin-bin-21`, and force users to override that with `temurin-bin-21 = some-other-jre;`.

Consequently, I think that the documentation should be more nuanced than what is proposed here. Allow for the possibility that depending on an abstract or a concrete package attribute may be appropriate, and that the choice depends on how much the package ‘knows’ about what it needs. I'd even be reasonably happy with language like ‘in most cases’ favoring the concrete attribute, just as long as there's enough wiggle room in the guidelines that nobody on a tree-wide crusade can use it to justify coming for `maptool` without proposing an equally dependency inversion principle–compliant solution.
