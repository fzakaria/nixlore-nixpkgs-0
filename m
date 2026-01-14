From: "gaerfield" <gaerfield@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bruno: nixpkgs version looks different compared to downloaded appimage
Date: Wed, 14 Jan 2026 08:49:55 +0000
Message-ID: <479819.c3748463017@nixpkgs.nixlore.dev>
In-Reply-To: <479819@nixpkgs.nixlore.dev>
References: <479819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479819#issuecomment-3748463017
X-GitHub-Login: gaerfield
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gepbird thx for taking a look into it.
> Why do I get new tab for the Runner, but you get a popup with different buttons? I just right clicked the collection then clicked on Run.

Oh shit, I wasn't clear about it. I have the requests organized in folders and right clicked on the folder. In our collection we have multiple directories testing different use cases/sequences. Selecting run on a folder then allows only selecting a subset of requests.

my reproduction:
* use `nix run nixpkgs/master#bruno`
* this collection (the opencollection spec is a neat feature!):
```yaml
opencollection: 1.0.0
info:
  name: nixpkgs-479819
config:
  proxy:
    inherit: true
    config:
      protocol: http
      hostname: ''
      port: ''
      auth:
        username: ''
        password: ''
      bypassProxy: ''
items:
  - info:
      name: first-folder
      type: folder
      seq: 1
    request:
      auth: inherit
    items:
      - info:
          name: first-request
          type: http
          seq: 1
        http:
          method: GET
          url: ''
          auth: inherit
        settings:
          encodeUrl: true
          timeout: 0
          followRedirects: true
          maxRedirects: 5
      - info:
          name: second-request
          type: http
          seq: 2
        http:
          method: GET
          url: ''
          auth: inherit
        settings:
          encodeUrl: true
          timeout: 0
          followRedirects: true
          maxRedirects: 5
bundled: true
extensions:
  bruno:
    ignore:
      - node_modules
      - .git
    exportedAt: '2026-01-14T08:47:36.225Z'
    exportedUsing: Bruno/3.0.2
```
* then:
https://github.com/user-attachments/assets/a21d7de0-6af0-4b07-bc1f-dfea0fbedccb

* will result in:
https://github.com/user-attachments/assets/4cf87ea6-7d2e-468b-9f9e-31f8005fa6a1

Sry for the trouble with incomplete instructions.
