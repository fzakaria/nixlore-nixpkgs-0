From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] various: fix builds and unbreak on darwin
Date: Wed, 04 Nov 2026 02:46:30 +0000
Message-ID: <581583.c6621152445@nixpkgs.nixlore.dev>
In-Reply-To: <581583@nixpkgs.nixlore.dev>
References: <581583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581583#issuecomment-6621152445
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iedame @sarahec Thank you both for caring about Darwin platform. This PR and discussion are focused on Darwin, but I don't feel Darwin is _singled out_ in its treatment: similar tracker issues were created for each major platform.

---

To address the process:

On one hand, we don't want to keep packages enabled if they don't ever build in Hydra. On the other hand, when we mark a package broken, we lose the _current_ signal, and it becomes hard to tell if re-enabling it back will not re-introduce a Hydra issue. Moreover, when we mark as broken and don't _document_ the exact reason _why_ we do so (in a comment or in a commit message), there's no _explicit_ criteria that one would need to fulfill to justify the revert later. It's hard to prove that, if re-enabled, the build won't fail in _some_ way, but it's usually possible to demonstrate that it won't fail in a _specific_ way.

(To be clear: I am _not_ making a claim that this process is not followed; just capturing what I as a maintainer would want to see captured whenever I come back to a package to re-enable a platform support.)

There are also _legitimate_ questions about how the lists are made. I understand there's some tooling used, but it's not widely shared. It would be helpful to see it in the open, so that reviewers could double-check the logic is sound and agreed upon. That would alleviate some concerns over _perceived_ arbitrariness or execution.

(And to be clear, sharing the tooling would help in case of other lists too. For example, those tracking inactive maintainers.)

---

Can we maybe agree that:

- tools / scripts / methodologies / criteria used to build "chopping block" lists should be in the open;
- specific _actionable_ reasons to mark as broken should be captured ("_doesn't build on Hydra_" is not actionable).

Of course, it doesn't mean the person to mark package broken has to _root cause_ the issue; just capturing an observed problem in _some detail_ can be more than enough.

Finally, I'll say: let's be kind to each other. Everyone makes mistakes.
