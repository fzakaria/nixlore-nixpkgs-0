From: "ameertaweel" <ameertaweel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postcss: 8.5.28 -> 8.5.33
Date: Sun, 22 Nov 2026 13:55:48 +0000
Message-ID: <570532.r6012590210@nixpkgs.nixlore.dev>
In-Reply-To: <570532@nixpkgs.nixlore.dev>
References: <570532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570532#pullrequestreview-6012590210
X-GitHub-Login: ameertaweel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Checked the following:

- Commit message follows the rules.
- The upstream changes are checked (changelog or compare link).
- License still matches the upstream license.
- The package builds.
  ```shell
  nix-build -A postcss https://github.com/r-ryantm/nixpkgs/archive/5f663ef300578132aeffcb0696e5c8b1e1ebc3e9.tar.gz
  ```
- The library works.
  - Created a test snippet with an LLM:
    ```js
    const fs = require("fs");
    const postcss = require("postcss");
    
    // Minimal inline plugin to demonstrate CSS transformation
    const demoPlugin = () => ({
      postcssPlugin: "demo-transform",
      Declaration(decl) {
        if (decl.prop === "user-select") {
          decl.cloneBefore({ prop: "-webkit-user-select" });
        }
        if (decl.value.includes("oklch")) {
          decl.value = "rgb(200, 100, 50)";
        }
      },
    });
    
    const css = fs.readFileSync(0, "utf-8"); // Reads CSS from stdin
    
    postcss([demoPlugin()])
      .process(css, { from: undefined })
      .then((result) => {
        console.log(result.css);
      })
      .catch((err) => {
        console.error(err.message);
        process.exit(1);
      });
    ```
  - Run via:
    ```bash
    NODE_PATH=./result/lib/node_modules node test.js << 'EOF'
    .card {
      display: flex;
      user-select: none;
      color: oklch(60% 0.15 50);
    }
    EOF
    ```
  - Output:
    ```console
    .card {
      display: flex;
      -webkit-user-select: none;
      user-select: none;
      color: rgb(200, 100, 50);
    }
    ```

Reviewed-by: ameertaweel <ameertaweel@users.noreply.github.com>
