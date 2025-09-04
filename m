From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add `override` function back to `buildArmTrustedFirmware` results for backward compatibility
Date: Thu, 04 Sep 2025 17:29:30 +0000
Message-ID: <440077.c3254753444@nixpkgs.nixlore.dev>
In-Reply-To: <440077@nixpkgs.nixlore.dev>
References: <440077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440077#issuecomment-3254753444
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, `overrideAttrs` is a bad interface because it exposes internal implementation details of derivations and is correspondingly fragile, hence https://github.com/NixOS/nixpkgs/pull/421201 to cut down on its in‐tree use. Explicit options exposed via `override` are public API that can have their implementation adjusted without breaking downstream consumers. `overrideAttrs` is useful for quick out‐of‐tree patching hacks, but it shouldn’t be part of our recommended public interface for generic builder functions.

cc @alyssais
