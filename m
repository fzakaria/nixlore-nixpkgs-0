From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: avoid crashing when fds are closed during switch by using `systemd-run --wait --verbose` instead of `systemd-run --pipe`
Date: Mon, 20 Apr 2026 16:49:15 +0000
Message-ID: <506897.c4282683499@nixpkgs.nixlore.dev>
In-Reply-To: <506897@nixpkgs.nixlore.dev>
References: <506897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506897#issuecomment-4282683499
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The point of switch-to-configuration is to switch the system to a configuration. It is a system component that leaves logging, user interface, etc. to the component calling into it. It should log to stdio and let its caller determine how those logs are handled, just like how we use systemd for daemons so they don't have to handle forking themselves off into safe execution environments. It doesn't make sense for a low-level system component to use defensive programming redundant to systemd's logging mechanisms to work around being run incorrectly for a use case.

nixos-rebuild-ng is a user interface that orchestrates stc, including on remote servers where the connection might drop. Its responsibility is to ensure that stc operates in a suitable environment, including ensuring that environment is isolated from the user's session and the inherent problems with the remote connection nixos-rebuild-ng manages itself. `systemd-run` is a very good way to do that.

> The initial purpose of systemd-run was to exactly avoid those disconnect issues but it seems it isn't helping

It *does* do this though. It precisely achieves its goal of isolating the switch from the session running nixos-rebuild-ng, as long as you don't explicitly pass a flag telling it to hook it up directly to the calling terminal like we do now, even though we know that calling terminal may disappear. Passing the flags to wait for it to finish and monitor its output, without coupling it directly to the calling terminal session, is not letting stc rely on implementation details, but expressing exactly the intent nixos-rebuild-ng has for its execution.
