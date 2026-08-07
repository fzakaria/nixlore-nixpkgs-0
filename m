From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] formats.yaml_1_1: use remarshal v2
Date: Fri, 07 Aug 2026 05:19:03 +0000
Message-ID: <547212.c5212744145@nixpkgs.nixlore.dev>
In-Reply-To: <547212@nixpkgs.nixlore.dev>
References: <547212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547212#issuecomment-5212744145
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> mediamtx fails to parse it for now sadly, is there some way to disable this change for now?

As you can see on https://goccy.github.io/go-yaml/?content=JVlBTUwgMS4xCi0tLQpmb286IGJhcg==, the go-yaml library mediamtx uses does parse this correctly but it creates an additional DirectiveNode which contains only a DirectiveNode.
This fails the check[^1]
```go
if len(file.Docs) != 1 {
	return fmt.Errorf("invalid YAML")
}
```
I think mediamtx should handle this better tbh.

[^1]: https://github.com/bluenviron/mediamtx/blob/v1.18.2/internal/conf/yamlwrapper/unmarshal.go#L84-L86
