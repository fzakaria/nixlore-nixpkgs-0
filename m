From: "zarelit" <zarelit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/homepage-dashboard: Quotes arround environment variable are misinterpreted.
Date: Thu, 14 May 2026 08:21:17 +0000
Message-ID: <490489.c4448972089@nixpkgs.nixlore.dev>
In-Reply-To: <490489@nixpkgs.nixlore.dev>
References: <490489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490489#issuecomment-4448972089
X-GitHub-Login: zarelit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh, wait, they are not. The former could be parsed as a broken object and would cause a syntax error. So the generated YAML seems to be correct.

homepage will replace on the string value of each field after parsing the config yaml so... unless there is a bug in the yaml generator, the quotes used around the string in the generated file are not relevant (wrt to the start of this issue)

I feel that the service should not implement the config as a freeforms because the config file of homepage expects lists of objects with a name in it such as 
```json
[ { "group1": [  { "service1": {} } ] } ]
```
and if you repeat this in multiple modules (e.g. to add two services to the same group) it will result in something like this
```json
[ 
{ "group1": [ { "service1": { } } ] } ,
{ "group1": [ { "service2": { } } ] }
]
```
and homepage will discard one of them
