From: "mrVanDalo" <mrVanDalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/vaultwarden: enable TLS
Date: Sat, 20 Dec 2025 13:22:26 +0000
Message-ID: <472563.rc2637113958@nixpkgs.nixlore.dev>
In-Reply-To: <472563.rc2636669034@nixpkgs.nixlore.dev>
References: <472563@nixpkgs.nixlore.dev> <472563.rc2636669034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472563#discussion_r2637113958
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/vaultwarden.nix b/nixos/tests/vaultwarden.nix
> @@ -90,6 +90,13 @@ let
>  
>                driver.find_element(By.XPATH, "//button[contains(., 'Save')]").click()
>              '';
> +

Couldn't make it work.

## 1 try

- added an `acme` node (importing `common/acme/server`)
- import `common/acme/client` on the `server` node
- add `security.pki.certificateFiles = [ nodes.acme.test-support.acme.caCert ];` on `client` node.

 not working (open for response)
```
vm-test-run-sqlite> subtest: log in with the cli
vm-test-run-sqlite> client: must succeed: bw --nointeraction --raw login meow@example.com also_super_secret_ZJWpBKZi668QGt
vm-test-run-sqlite> client # Unable to fetch ServerConfig from https://server/api FetchError: request to https://server/api/config failed, reason: unable to get local issuer certificate
vm-test-run-sqlite> client #     at ClientRequest.<anonymous> (/nix/store/67230aim3yqr2iskqzrb2dyrdv6sw3sk-bitwarden-cli-2025.11.0/lib/node_modules/@bitwarden/clients/node_modules/node-fetch/lib/index.js:1505:11)
vm-test-run-sqlite> client #     at ClientRequest.emit (node:events:519:28)
vm-test-run-sqlite> client #     at emitErrorEvent (node:_http_client:107:11)
vm-test-run-sqlite> client #     at TLSSocket.socketErrorListener (node:_http_client:574:5)
vm-test-run-sqlite> client #     at TLSSocket.emit (node:events:519:28)
vm-test-run-sqlite> client #     at emitErrorNT (node:internal/streams/destroy:170:8)
vm-test-run-sqlite> client #     at emitErrorCloseNT (node:internal/streams/destroy:129:3)
vm-test-run-sqlite> client #     at process.processTicksAndRejections (node:internal/process/task_queues:90:21) {
vm-test-run-sqlite> client #   type: 'system',
vm-test-run-sqlite> client #   errno: 'UNABLE_TO_GET_ISSUER_CERT_LOCALLY',
vm-test-run-sqlite> client #   code: 'UNABLE_TO_GET_ISSUER_CERT_LOCALLY'
vm-test-run-sqlite> client # }
vm-test-run-sqlite> client # FetchError: request to https://server/identity/accounts/prelogin failed, reason: unable to get local issuer certificate
```
## 2 try

- added an `acme` node (importing `common/acme/server`)
- import `common/acme/client` on the `server` node
- import `common/acme/client` on the `client` node

 not working (open for response)
```
vm-test-run-sqlite> subtest: log in with the cli
vm-test-run-sqlite> client: must succeed: bw --nointeraction --raw login meow@example.com also_super_secret_ZJWpBKZi668QGt
vm-test-run-sqlite> client # Unable to fetch ServerConfig from https://server/api FetchError: request to https://server/api/config failed, reason: unable to get local issuer certificate
vm-test-run-sqlite> client #     at ClientRequest.<anonymous> (/nix/store/67230aim3yqr2iskqzrb2dyrdv6sw3sk-bitwarden-cli-2025.11.0/lib/node_modules/@bitwarden/clients/node_modules/node-fetch/lib/index.js:1505:11)
vm-test-run-sqlite> client #     at ClientRequest.emit (node:events:519:28)
vm-test-run-sqlite> client #     at emitErrorEvent (node:_http_client:107:11)
vm-test-run-sqlite> client #     at TLSSocket.socketErrorListener (node:_http_client:574:5)
vm-test-run-sqlite> client #     at TLSSocket.emit (node:events:519:28)
vm-test-run-sqlite> client #     at emitErrorNT (node:internal/streams/destroy:170:8)
vm-test-run-sqlite> client #     at emitErrorCloseNT (node:internal/streams/destroy:129:3)
vm-test-run-sqlite> client #     at process.processTicksAndRejections (node:internal/process/task_queues:90:21) {
vm-test-run-sqlite> client #   type: 'system',
vm-test-run-sqlite> client #   errno: 'UNABLE_TO_GET_ISSUER_CERT_LOCALLY',
vm-test-run-sqlite> client #   code: 'UNABLE_TO_GET_ISSUER_CERT_LOCALLY'
vm-test-run-sqlite> client # }
vm-test-run-sqlite> client # FetchError: request to https://server/identity/accounts/prelogin failed, reason: unable to get local issuer certificate
```
## 3 try

- import `common/acme/server` on the `server` node
- import `common/acme/client` on the `client` node

=> not working (port 443 cant be opened by nginx)

I'm out of ideas.

I think that the bw `client` get the caCert injected, but not the certificate from the `server` node. But in my understanding this should work, if the certificate from `server` node is signed by `acme` node, and `client` node trusts the caCert of `acme` node. 🤷
