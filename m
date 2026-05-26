From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tzpfms: init
Date: Tue, 26 May 2026 22:57:36 +0000
Message-ID: <517991.c4549714932@nixpkgs.nixlore.dev>
In-Reply-To: <517991@nixpkgs.nixlore.dev>
References: <517991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517991#issuecomment-4549714932
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The 'problem' with tzpfms is that there's not really a file anywhere.

Well this is the whole point of using sockets to provide credentials.

> If the absolute path refers to an AF_UNIX stream socket in the file system a connection is made to it (once at process invocation) and the credential data read from the connection, providing an easy IPC integration point for dynamically transferring credentials from other services.

There doesn't have to be any sort of a backing file or anything like that. You just define a systemd service (the credential provider) that listens on a socket, systemd contacts that socket to request a credential by name whenever the credential is needed, and the service responds over the socket with the credential data. It's systemd that stores it in a file in `$CREDENTIALS_DIRECTORY`, which allows the requesting service to just read the credentials it wants from those files (which are private to the service) rather than having to know how to talk to each potential provider that might provide them. So I think this is a very good fit for getting ZFS keys from arbitrary other sources, including stuff like keys produced by the TPM. The credential can just be named for the dataset, the providing service can talk to the TPM to get the key and output it over the socket, and `zfs-import-${pool}.service` can just load keys from the corresponding credential file if it exists and fallback to the builtin methods otherwise.

That said, I do see the issues now:

1. `tzpfms` relies on information stored in ZFS properties on the dataset, so the pool has to be imported before it can produce a key. But systemd credentials are loaded during service start, so when contacting sockets to gather credentials required for `zfs-import-${pool}.service`, the process to import the pool hasn't begun yet. This could be solved by moving the `load-key` operations into their own services though, which `zfs-import-${pool}.service` would start at runtime, which is probably a good idea in its own right.
2. More importantly, `tzpfms` doesn't produce a key to pass to `zfs load-key` at all; it just directly calls `libzfs` to load the key itself. I'm not actually sure this is a good idea; it's not clear to me that `libzfs` is a stable interface and it kinda seems like it might just be intended as internal. Regardless, I do think it would be a good idea for it to support the socket activated use case, but of course new features for `tzpfms` are out of scope for NixOS, so there's not really anything we can do about that.
