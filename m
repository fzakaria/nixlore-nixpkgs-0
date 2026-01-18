From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pypyPackages` & `python2Packages` cannot instantiate expressions with fixed-point arguments to `buildPython*`
Date: Sun, 18 Jan 2026 18:19:57 +0000
Message-ID: <477098.c3765570430@nixpkgs.nixlore.dev>
In-Reply-To: <477098@nixpkgs.nixlore.dev>
References: <477098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477098#issuecomment-3765570430
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue is trickier than I had thought.

`python2Packages.buildPythonPackage` and `python3Packages.buildPythonPackage` has been out-of-sync for a long time. There are quite a few arguments that `python3Packages.buildPythonPackage` takes but `python2Packages.buildPythonPackage` doesn't, and attributes the former passes but the latter doesn't.

Before `finalAttrs`, such incompatibility is passed silently until the packages get build or overridden. However, with `finalAttrs.${attributeName}`, the "attribute not found" error occurs at eval time.
