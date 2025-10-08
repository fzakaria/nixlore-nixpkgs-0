From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linphonePackages: update & refactor
Date: Wed, 08 Oct 2025 14:58:17 +0000
Message-ID: <444603.c3381978264@nixpkgs.nixlore.dev>
In-Reply-To: <444603@nixpkgs.nixlore.dev>
References: <444603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444603#issuecomment-3381978264
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to fix `ilbc` and pushed a commit for it, but `osmo-hnbgw` seems to be unrelated to the CMake update. However, the library that was impacted (`libosmoabis`) by the linphone refactor does build, and given that `osmo-hnbgw` also doesn't build on master, I'd say it's unrelated. Here's an excerpt from the build logs:
```
hnbgw_cn.c: In function 'resolve_addr_name':
hnbgw_cn.c:556:56: error: invalid use of undefined type 'struct osmo_ss7_instance'
  556 |                      " cs7 instance %d != %d\n", (*ss7)->cfg.id, ss7_tmp->cfg.id);
      |                                                        ^~
hnbgw_cn.c:556:73: error: invalid use of undefined type 'struct osmo_ss7_instance'
  556 |                      " cs7 instance %d != %d\n", (*ss7)->cfg.id, ss7_tmp->cfg.id);
      |                                                                         ^~
hnbgw_cn.c:556:56: error: invalid use of undefined type 'struct osmo_ss7_instance'
  556 |                      " cs7 instance %d != %d\n", (*ss7)->cfg.id, ss7_tmp->cfg.id);
      |                                                        ^~
hnbgw_cn.c:556:73: error: invalid use of undefined type 'struct osmo_ss7_instance'
  556 |                      " cs7 instance %d != %d\n", (*ss7)->cfg.id, ss7_tmp->cfg.id);
      |                                                                         ^~
hnbgw_cn.c:556:56: error: invalid use of undefined type 'struct osmo_ss7_instance'
  556 |                      " cs7 instance %d != %d\n", (*ss7)->cfg.id, ss7_tmp->cfg.id);
      |                                                        ^~
hnbgw_cn.c:556:73: error: invalid use of undefined type 'struct osmo_ss7_instance'
  556 |                      " cs7 instance %d != %d\n", (*ss7)->cfg.id, ss7_tmp->cfg.id);
      |                                                                         ^~
hnbgw_rua.c: In function 'rua_to_scu':
hnbgw_rua.c:283:25: warning: 'ranap_cn_rx_co_decode' is deprecated: Use ranap_cn_rx_co_decode2() instead, the first arg is not used [-Wdeprecated-declarations]
  283 |                         rc = ranap_cn_rx_co_decode(map, message, msgb_l2(prim->oph.msg), msgb_l2len(prim->oph.msg));
      |                         ^~
hnbgw_cn.c:556:56: error: invalid use of undefined type 'struct osmo_ss7_instance'
  556 |                      " cs7 instance %d != %d\n", (*ss7)->cfg.id, ss7_tmp->cfg.id);
      |                                                        ^~
In file included from hnbgw_rua.c:46:
/nix/store/ca6fdbgcnb1vkjvs7d91fx6nr3izm1la-osmo-iuh-1.6.0/include/osmocom/ranap/ranap_common_cn.h:24:5: note: declared here
   24 | int ranap_cn_rx_co_decode(void *unused, ranap_message *message, uint8_t *data, size_t len)
      |     ^~~~~~~~~~~~~~~~~~~~~
hnbgw_cn.c:556:73: error: invalid use of undefined type 'struct osmo_ss7_instance'
  556 |                      " cs7 instance %d != %d\n", (*ss7)->cfg.id, ss7_tmp->cfg.id);
      |                                                                         ^~
hnbgw_cn.c: In function 'hnbgw_cnlink_init':
hnbgw_cn.c:598:20: error: invalid use of undefined type 'struct osmo_ss7_instance'
  598 |                 ss7->cfg.primary_pc = (23 << 3) + 5;
      |                    ^~
hnbgw_cn.c:601:38: error: invalid use of undefined type 'struct osmo_ss7_instance'
  601 |         if (!osmo_ss7_pc_is_valid(ss7->cfg.primary_pc)) {
      |                                      ^~
hnbgw_cn.c:603:25: error: invalid use of undefined type 'struct osmo_ss7_instance'
  603 |                      ss7->cfg.id);
      |                         ^~
hnbgw_cn.c:603:25: error: invalid use of undefined type 'struct osmo_ss7_instance'
  603 |                      ss7->cfg.id);
      |                         ^~
hnbgw_cn.c:603:25: error: invalid use of undefined type 'struct osmo_ss7_instance'
  603 |                      ss7->cfg.id);
      |                         ^~
hnbgw_cn.c:603:25: error: invalid use of undefined type 'struct osmo_ss7_instance'
  603 |                      ss7->cfg.id);
      |                         ^~
hnbgw_cn.c:606:23: error: invalid use of undefined type 'struct osmo_ss7_instance'
  606 |         local_pc = ss7->cfg.primary_pc;
      |                       ^~
hnbgw_cn.c:611:68: error: invalid use of undefined type 'struct osmo_ss7_instance'
  611 |         gw->sccp.client = osmo_sccp_simple_client_on_ss7_id(gw, ss7->cfg.id, "OsmoHNBGW",
      |                                                                    ^~
```
Unfortunately I'm not familiar with the project, so I'm not sure what exactly the issue is. A quick glance at the [release tags](https://github.com/osmocom/osmo-hnbgw/tags) suggest that it's been out of date for a while. Given the lack of maintainers, we could think about removing it, but that'd probably best happen in a separate PR.
