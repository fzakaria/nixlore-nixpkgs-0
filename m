From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: use cargoHash from finalAttrs
Date: Fri, 19 Dec 2025 18:30:50 +0000
Message-ID: <472287.c3676093403@nixpkgs.nixlore.dev>
In-Reply-To: <472287@nixpkgs.nixlore.dev>
References: <472287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472287#issuecomment-3676093403
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RossSmyth You are right; I should provide alternatives to make the review constructive. Thank you for sharing the reason behind your closing PR and help me improve my reviewing.

@Prince213 I apologize for blocking this PR with non-informative review.

Here are some options I could think of:

- The first decision would be whether to override cargoDeps with attributes on the main result package, such as `cargoHash` and `cargoLock`.
  - If yes, we'll need this merged, but then it would make more sense to reference `cargoLock` and `vendorDir` from `finalAttrs`, too.
  - If no, we'll add the above attributes into `excludeDrvArgNames` and treat them as syntax sugar to define the `cargoDeps`. All the overriding will go straight to `cargoDeps`. This is more simple implementation-wise, but requires more effort for users to switch between different ways of defining `cargoDeps`, especially because of the coupling between the main package and `cargoDeps` regarding source unpacking and patching.
- If we choose to override `cargoHash` and its siblings, the next decision would be "how to override other attributes of `cargoDeps`," considering the possibility for switching the way of defining cargoDeps.
  - A straightforward answer would be "just override cargoDeps", but switching the way of defining cargoDeps could break previous overrides.
  - Another way is to have something like `passthru.defaultCargoDeps.fromCargoVendor`, `passthru.defaultCargoDeps.fromCargoLock` or something, and make the `cargoDeps` attributes reference `finalAttrs.defaultCargoDeps.<choice>`. This is more extensible and could dynamically switch between ways of definition without breaking, but it is also more complex and require dedicated documentation.
