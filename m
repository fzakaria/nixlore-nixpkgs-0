From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_stalwart_0.15.5_=E2=86=92_0.16.0_(+ui,spamr?= =?utf-8?q?ules)?=
Date: Tue, 23 Jun 2026 01:21:13 +0000
Message-ID: <511880.c4774697164@nixpkgs.nixlore.dev>
In-Reply-To: <511880@nixpkgs.nixlore.dev>
References: <511880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511880#issuecomment-4774697164
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for taking care of the merge, @happysalada. Reopening this issue since module is not updated yet (forgot "resolves X"  auto closes issues).

Are there any objections to creating a new stalwart module that is only compatible with `0.16.x` and greater? I think it will allow for a much easier migration path between `0.15.x` to `0.16.x` and make it easier to maintain going forward since we do not have to carry the backwards compatibility debt.

My thought process on migrating with 2 service module approach on a single instance mail server:

* `services.stalwart_latest.*` (name is WIP) deployed on same server as `services.stalwart.*`
*  deploy `stalwart-proxy` to front load the `stalwart_latest` and `stalwart` instances. In same step, update port configuration for `services.stalwart`
* perform account migration between `stalwart` -> `stalwart_latest` with `stalwart-vandelay`
* disable the `stalwart` instance by setting the `services.stalwart.enable` setting to `false` and reactivating. Can delete the data directory or move to cold storage
* optionally, remove proxy and update port configuration on `stalwart_latest`
