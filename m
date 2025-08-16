From: "yueneiqi" <yueneiqi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] collectl: init at 4.3.20.1
Date: Sat, 16 Aug 2025 10:33:24 +0000
Message-ID: <433364.c3193571993@nixpkgs.nixlore.dev>
In-Reply-To: <433364@nixpkgs.nixlore.dev>
References: <433364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433364#issuecomment-3193571993
X-GitHub-Login: yueneiqi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some investigation, I have decided to discontinue the effort to package these tools(InfiniBand Tools & lctl). Instead, they will be left unpatched, and I will add documentation explaining their status and how to use them. Users who have installed these tools locally can still point to their location via the configuration file.

Here is a summary of my findings, which may be helpful for new contributors:

---

#### 1. InfiniBand Tools

The most relevant source for these tools appears to be NVIDIA's **MLNX_OFED** driver package. An examination of the community LTS version (`24.10-3.2.5.0`) revealed the following:

* **`ofed_info`**: Found as a standalone executable script: `./ofed-scripts-24.10/ofed_info`.
* **`perfquery`**: Located within the `infiniband-diags` package, with source code at `./rdma-core-2410mlnx54/infiniband-diags/perfquery.c`. （avaliable in `rdma-core` nix pkg）
* **`get_pcounter` & `vstat`**: Not found as standalone tools. They appear to be internal functions or references within kernel modules rather than user-facing executables.

In summary, `infiniband-diags` contains `perfquery` and other useful diagnostic tools, while `ofed_info` is a separate utility script. 

Notably, the absence of these InfiniBand-specific tools does not impact the functionality of general-purpose monitoring utilities. For example, collectl runs well in a standard Ethernet environment.

---

#### 2. Lustre (`lctl`)

I found that support for Lustre was intentionally disabled in `collectl` starting with version 4.0.4 (see commit `11eb4b4d`). Therefore, there is no need to create a patch for it.

For anyone interested in packaging Lustre in the future, here are some helpful resources:
* **BeeGFS Gist**: A guide for building BeeGFS, a similar parallel file system. ([link](https://gist.github.com/juselius/7c1584c75530bc85cec31c3d13156a75))
* **Related Discussion**: A GitHub issue with relevant context. ([link](https://github.com/Nix-QChem/NixOS-QChem/issues/3))
