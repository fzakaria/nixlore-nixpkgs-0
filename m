From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] plover-lapwing-aio: init at 1.5.0
Date: Sun, 10 May 2026 14:20:21 +0000
Message-ID: <517588.c4415508357@nixpkgs.nixlore.dev>
In-Reply-To: <517588@nixpkgs.nixlore.dev>
References: <517588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517588#issuecomment-4415508357
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for reviewing and approving!

> adding my own plugin I'm developing to plover's dependencies using overridePythonArgs caused a failure somewhere because plover was defined twice

Sorry to hear that, but adding a plugin to `python3Packages.plover`'s dependency doesn't sound right to me. As a Python package, `plover` could be a dependency of a Plover plugin, but not the other way around.

> the only thing that might need changing is that `plover` _might_ need to be moved to `buildInputs`

Adding `python3Packages.plover` might work with current `buildPythonPackage` implementation. Still, the purpose of `dependencies` and `build-system`, IMHO, is to separate the interface from the implementation. To be frank, I think the the `propagatedBuildInputs`-based implementation is ugly and bound to change, and we shouldn't rely on it too much.

Considering that Plover discovers plugin by iterating through all installed Python packages and modules (which the Plover upstream documented explicitly), placing Plover the Python package and its dependencies into the same environment using `python3.withPackages` is the most reliable way to make a plugin available. If we worry about collisions when a user installs the constructed env-package to their profile, we could make a wrapper that only expose necessary files for installation.
