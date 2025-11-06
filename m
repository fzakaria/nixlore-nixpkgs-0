From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {lima,colima}: use pkill from nixpkgs on non-darwin
Date: Thu, 06 Nov 2025 04:42:25 +0000
Message-ID: <458941.r3425987259@nixpkgs.nixlore.dev>
In-Reply-To: <458941@nixpkgs.nixlore.dev>
References: <458941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458941#pullrequestreview-3425987259
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thank you for this PR! I :+1: at least for lima package.

NOTE: I don't know why the remaining test doesn't fail in the checkPhase...
```console
> git checkout v1.2.1
HEAD is now at dfecd3e8 Merge pull request #3750 from AkihiroSuda/dev-1.2

> rg '/usr/bin/pkill'
pkg/networks/usernet/recoincile.go
147:            cmd := exec.Command("/usr/bin/pkill", "-F", pidFile)

pkg/networks/commands_test.go
103:    assert.Equal(t, cmd, "/usr/bin/pkill -F "+filepath.Join(varRunDir, "name_daemon.pid"))

pkg/networks/commands.go
126:    return fmt.Sprintf("/usr/bin/pkill -F %s", c.PIDFile(name, daemon))
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 458941`
Commit: `73c9b4319dc4327001dc46ba912d937c3ba51fe6`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- colima
- lima

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- colima
- lima

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- colima

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- colima

Reviewed-by: kachick <kachick@users.noreply.github.com>
