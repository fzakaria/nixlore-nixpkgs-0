From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stalwart: add module-specific `stateVersion`, clean up and switch logging from stdout to journal
Date: Thu, 09 Apr 2026 05:50:21 +0000
Message-ID: <489143.c4211745297@nixpkgs.nixlore.dev>
In-Reply-To: <489143@nixpkgs.nixlore.dev>
References: <489143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489143#issuecomment-4211745297
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the feedback. I agree that users shouldn't be updating their `stateVersion`, and this PR addresses exactly that by providing Stalwart with its own independent state version option so that it can be enabled on its own, separately from NixOS's state version. For example, one of my servers has the NixOS state version set to 24.05, but I'd want to use the latest Stalwart storage format without having to manually disable the 24.05 configuration applied by the module. The changes here begin a pattern where individual modules can have their own state versions, which provides NixOS users (and possibly users of other OSs with modular services) with more flexibility.

An easy change we could do to possibly improve UX would be to make this opt-in and have the option default to `system.stateVersion`. It'd still be discoverable even if it didn't have the error. It's important enough to be in the release notes but maybe it indeed should be opt-in?
