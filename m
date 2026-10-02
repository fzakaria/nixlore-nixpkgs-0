From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: multiple fixes
Date: Fri, 02 Oct 2026 13:47:13 +0000
Message-ID: <569264.c5953796097@nixpkgs.nixlore.dev>
In-Reply-To: <569264@nixpkgs.nixlore.dev>
References: <569264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569264#issuecomment-5953796097
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, this one seems to fall flat due to a lack of what seems to be https://github.com/ceph/ceph/commit/ea218daf73965fdaee54693bbfcd675c031992f9.
```text
/build/ceph-20.2.4.tar.gz-patched/src/mds/Server.cc: In member function 'virtual void Batch_Getattr_Lookup::_respond(int)':
/build/ceph-20.2.4.tar.gz-patched/src/mds/Server.cc:154:65: error: call of overloaded 'make_message<MClientReply>(const MClientRequest&, int&)' is ambiguous
  154 |     server->reply_client_request(mdr, make_message<MClientReply>(*mdr->client_request, r));
      |                                       ~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~
  • there are 2 candidates
In file included from /build/ceph-20.2.4.tar.gz-patched/src/common/TrackedOp.h:29,
                 from /build/ceph-20.2.4.tar.gz-patched/src/mds/Mutation.h:34,
                 from /build/ceph-20.2.4.tar.gz-patched/src/mds/Server.h:18,
                 from /build/ceph-20.2.4.tar.gz-patched/src/mds/Server.cc:15:
    • candidate 1: 'ceph::ref_t<T> ceph::make_message(Args&& ...) [with T = MClientReply; Args = {const MClientRequest&, int&}; ref_t<T> = boost::intrusive_ptr<MClientReply>]'
      /build/ceph-20.2.4.tar.gz-patched/src/msg/Message.h:595:16:
        595 | ceph::ref_t<T> make_message(Args&&... args) {
            |                ^~~~~~~~~~~~
    • candidate 2: 'MURef<T> crimson::make_message(Args&& ...) [with T = MClientReply; Args = {const MClientRequest&, int&}; MURef<T> = std::unique_ptr<MClientReply, ceph::common::UniquePtrDeleter>]'
      /build/ceph-20.2.4.tar.gz-patched/src/msg/Message.h:602:10:
        602 | MURef<T> make_message(Args&&... args) {
            |          ^~~~~~~~~~~~
```
Before I end up cherry-picking all of the commits from that PR, I'll try and rebase that PR onto 20.2.4, fix the merge conflicts, and then *format-patch* that into a proper diff we can vendor.
